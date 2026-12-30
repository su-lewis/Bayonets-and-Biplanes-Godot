@tool
extends Polygon2D
class_name DestructibleGround

@export var map_width: int = 13500:
	set(value):
		map_width = maxi(value, 100)
		if Engine.is_editor_hint() and is_inside_tree():
			_force_rebuild()

@export var base_ground_level: float = 0.0:
	set(value):
		base_ground_level = value
		if Engine.is_editor_hint() and is_inside_tree():
			_force_rebuild()

@export var lane_thickness: float = 250.0:
	set(value):
		lane_thickness = value
		if Engine.is_editor_hint() and is_inside_tree():
			_force_rebuild()

@export var visual_resolution: int = 20
@export var custom_texture_scale: float = 0.25

var height_map: PackedFloat32Array = []

# --- CHUNKING OPTIMIZATION ---
var chunk_size_px: int = 2000
var chunks: Array[Polygon2D] = []
var dirty_chunks: Dictionary = {}

func _ready() -> void:
	if not Engine.is_editor_hint():
		_force_rebuild()

func _physics_process(_delta: float) -> void:
	if Engine.is_editor_hint() or dirty_chunks.is_empty():
		return

	for chunk_idx in dirty_chunks.keys():
		_update_chunk(chunk_idx)
	dirty_chunks.clear()

func _sample_count() -> int:
	return maxi(2, ceili(float(map_width - 1) / float(visual_resolution)) + 1)

func _sample_to_x(idx: int) -> float:
	return minf(float(idx * visual_resolution), float(map_width - 1))

func mark_region_dirty(start_x: int, end_x: int) -> void:
	if chunks.is_empty():
		return
	var start_chunk: int = clampi(start_x / chunk_size_px, 0, chunks.size() - 1)
	var end_chunk: int = clampi(end_x / chunk_size_px, 0, chunks.size() - 1)

	for i in range(start_chunk, end_chunk + 1):
		dirty_chunks[i] = true

func blow_crater(hit_x_global: float, radius: int, max_depth: float) -> void:
	if radius <= 0 or height_map.is_empty():
		return

	var center_x: float = to_local(Vector2(hit_x_global, 0.0)).x
	var start_x: float = maxf(0.0, center_x - float(radius))
	var end_x: float = minf(float(map_width - 1), center_x + float(radius))

	var start_idx: int = clampi(int(floorf(start_x / float(visual_resolution))), 0, height_map.size() - 1)
	var end_idx: int = clampi(int(ceilf(end_x / float(visual_resolution))), 0, height_map.size() - 1)
	var max_allowed_y: float = base_ground_level + lane_thickness - 10.0
	var inv_radius: float = 1.0 / float(radius)
	var dirty: bool = false

	for i in range(start_idx, end_idx + 1):
		var sx: float = _sample_to_x(i)
		var t: float = absf(sx - center_x) * inv_radius
		if t >= 1.0:
			continue
		# Smooth parabolic bowl instead of sharp V cone
		var slope_factor: float = 1.0 - (t * t)
		var new_y: float = minf(height_map[i] + max_depth * slope_factor, max_allowed_y)
		if new_y > height_map[i]:
			height_map[i] = new_y
			dirty = true

	if dirty:
		mark_region_dirty(int(start_x), int(end_x))

# --- TRENCH DIGGING ---
func carve_trench_step(hit_x_global: float, flat_width: int, slope_width: int, trench_depth: float, dig_speed: float) -> bool:
	if height_map.is_empty():
		return true

	var safe_slope: float = maxf(float(slope_width), 1.0)
	var center_x: float = to_local(Vector2(hit_x_global, 0.0)).x
	var total_half_w: float = float(flat_width) + safe_slope
	var start_x: float = maxf(0.0, center_x - total_half_w)
	var end_x: float = minf(float(map_width - 1), center_x + total_half_w)

	var start_idx: int = clampi(int(floorf(start_x / float(visual_resolution))), 0, height_map.size() - 1)
	var end_idx: int = clampi(int(ceilf(end_x / float(visual_resolution))), 0, height_map.size() - 1)

	var target_floor_y: float = base_ground_level + trench_depth
	var needs_visual_update: bool = false
	var is_finished: bool = true

	for i in range(start_idx, end_idx + 1):
		var distance: float = absf(_sample_to_x(i) - center_x)
		var target_y: float = base_ground_level

		if distance <= float(flat_width):
			target_y = target_floor_y
		elif distance < total_half_w:
			var slope_pct: float = 1.0 - ((distance - float(flat_width)) / safe_slope)
			target_y = base_ground_level + (trench_depth * slope_pct)
		else:
			continue

		if height_map[i] < target_y:
			height_map[i] = minf(height_map[i] + dig_speed, target_y)
			needs_visual_update = true

		if height_map[i] < target_y:
			is_finished = false

	if needs_visual_update:
		mark_region_dirty(int(start_x), int(end_x))

	return is_finished

# --- TERRAIN CRUSHING (HEAVY VEHICLE TRACKS) ---
func crush_dirt(hit_x_global: float, crush_amount: float) -> void:
	if crush_amount <= 0.001 or height_map.is_empty():
		return

	var center_x: float = to_local(Vector2(hit_x_global, 0.0)).x
	# At least visual_resolution so contacts between grid points always deform nearest samples
	var crush_radius: float = maxf(24.0, float(visual_resolution))
	var start_x: float = maxf(0.0, center_x - crush_radius)
	var end_x: float = minf(float(map_width - 1), center_x + crush_radius)

	var start_idx: int = clampi(int(floorf(start_x / float(visual_resolution))), 0, height_map.size() - 1)
	var end_idx: int = clampi(int(ceilf(end_x / float(visual_resolution))), 0, height_map.size() - 1)
	var max_allowed_y: float = base_ground_level + lane_thickness - 10.0
	var needs_visual_update: bool = false

	for i in range(start_idx, end_idx + 1):
		var distance: float = absf(_sample_to_x(i) - center_x)
		if distance >= crush_radius:
			continue
		var pressure_factor: float = 1.0 - (distance / crush_radius)
		var target_y: float = minf(height_map[i] + crush_amount * pressure_factor, max_allowed_y)
		if target_y > height_map[i]:
			height_map[i] = target_y
			needs_visual_update = true

	if needs_visual_update:
		mark_region_dirty(int(start_x), int(end_x))

func _force_rebuild() -> void:
	var count: int = _sample_count()
	if height_map.size() != count:
		height_map.resize(count)
	height_map.fill(base_ground_level)

	if Engine.is_editor_hint():
		_update_main_editor_polygon()
	else:
		self.polygon = PackedVector2Array()
		for c in chunks:
			if is_instance_valid(c):
				c.queue_free()
		chunks.clear()
		dirty_chunks.clear()

		var num_chunks: int = ceili(float(map_width) / float(chunk_size_px))
		for i in range(num_chunks):
			var chunk_poly := Polygon2D.new()
			chunk_poly.texture = self.texture
			chunk_poly.texture_repeat = Polygon2D.TEXTURE_REPEAT_ENABLED
			chunk_poly.color = self.color
			chunk_poly.z_index = self.z_index
			add_child(chunk_poly)
			chunks.append(chunk_poly)
			_update_chunk(i)

func _update_main_editor_polygon() -> void:
	if height_map.is_empty():
		return
	var count: int = height_map.size()
	var points := PackedVector2Array()
	var uvs := PackedVector2Array()
	points.resize(count + 2)
	uvs.resize(count + 2)

	for i in range(count):
		var pt := Vector2(_sample_to_x(i), height_map[i])
		points[i] = pt
		uvs[i] = pt / custom_texture_scale

	var lane_bottom_y: float = base_ground_level + lane_thickness
	var bottom_right := Vector2(float(map_width - 1), lane_bottom_y)
	var bottom_left := Vector2(0.0, lane_bottom_y)
	points[count] = bottom_right
	uvs[count] = bottom_right / custom_texture_scale
	points[count + 1] = bottom_left
	uvs[count + 1] = bottom_left / custom_texture_scale

	self.polygon = points
	self.uv = uvs

func _update_chunk(chunk_idx: int) -> void:
	if chunk_idx < 0 or chunk_idx >= chunks.size() or height_map.is_empty():
		return

	var start_x: int = chunk_idx * chunk_size_px
	var end_x: int = mini(start_x + chunk_size_px, map_width - 1)

	var start_i: int = clampi(start_x / visual_resolution, 0, height_map.size() - 1)
	var end_i: int = clampi(int(ceilf(float(end_x) / float(visual_resolution))), 0, height_map.size() - 1)
	var top_count: int = end_i - start_i + 1

	var points := PackedVector2Array()
	var uvs := PackedVector2Array()
	points.resize(top_count + 2)
	uvs.resize(top_count + 2)

	for offset in range(top_count):
		var i: int = start_i + offset
		var pt := Vector2(_sample_to_x(i), height_map[i])
		points[offset] = pt
		uvs[offset] = pt / custom_texture_scale

	var lane_bottom_y: float = base_ground_level + lane_thickness
	var bottom_right := Vector2(_sample_to_x(end_i), lane_bottom_y)
	var bottom_left := Vector2(_sample_to_x(start_i), lane_bottom_y)
	points[top_count] = bottom_right
	uvs[top_count] = bottom_right / custom_texture_scale
	points[top_count + 1] = bottom_left
	uvs[top_count + 1] = bottom_left / custom_texture_scale

	chunks[chunk_idx].polygon = points
	chunks[chunk_idx].uv = uvs

func get_exact_height(local_x: float) -> float:
	if height_map.is_empty():
		return base_ground_level
	var clamped_x: float = clampf(local_x, 0.0, float(map_width - 1))
	var i0: int = clampi(int(floorf(clamped_x / float(visual_resolution))), 0, height_map.size() - 1)
	var i1: int = clampi(i0 + 1, 0, height_map.size() - 1)
	if i0 == i1:
		return height_map[i0]
	var x0: float = _sample_to_x(i0)
	var x1: float = _sample_to_x(i1)
	var span: float = maxf(x1 - x0, 0.001)
	return lerpf(height_map[i0], height_map[i1], clampf((clamped_x - x0) / span, 0.0, 1.0))

func get_ground_bottom_y(_local_x: float = 0.0) -> float:
	return base_ground_level + lane_thickness