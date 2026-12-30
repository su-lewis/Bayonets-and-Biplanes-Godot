extends Node
class_name VehiclePhysics

signal engine_stalled
signal engine_restarted

var unit: CharacterBody2D
var sprite: Node2D
var ground_node: Polygon2D

var current_speed: float = 0.0
var velocity_x: float = 0.0
var vertical_velocity: float = 0.0
var angular_velocity: float = 0.0
var current_mud_sink_ratio: float = 0.0
var gravity: float = 980.0

var is_stalled: bool = false
var is_skidding: bool = false

var cached_track_points: Array[Vector2] = []
var com_offset: Vector2 = Vector2.ZERO
var track_half_length: float = 32.0
var _setup_sprite_scale: Vector2 = Vector2.ONE

# Reused contact buffers (zero Dictionary allocations per physics frame)
var _c_pt: Array[Vector2] = []
var _c_r: Array[Vector2] = []
var _c_n: Array[Vector2] = []
var _c_t: Array[Vector2] = []
var _c_jn: PackedFloat32Array = []
var _c_jt: PackedFloat32Array = []

# --- REALISM & TUNING PARAMETERS ---
@export_group("Weight & Rotation")
@export var gravity_scale: float = 0.72
@export var tank_inertia_factor: float = 5.0
@export var tank_max_angular_speed: float = 0.75
@export var max_pitch_angle: float = 0.78
@export var com_belly_ratio: float = 0.62

@export_group("Traction, Skidding & Stall")
@export var drive_traction_mu: float = 0.85
@export var brake_traction_mu: float = 1.05
@export var skid_traction_mu: float = 0.28
@export var stall_angle: float = 0.62
@export var stall_recover_angle: float = 0.42
@export var stall_overload_delay: float = 0.30
@export var stall_restart_cooldown: float = 1.60

@export_group("Hull Contact")
@export var pitch_projection_gain: float = 0.35
@export var max_failsafe_step_rot: float = 0.04
@export var hard_clip_margin: float = 2.0

const SUBSTEPS: int = 2
const VELOCITY_ITERS: int = 8
const POSITION_ITERS: int = 4
const EDGE_SAMPLE_STEP: float = 14.0

var _stall_overload_timer: float = 0.0
var _stall_cooldown_timer: float = 0.0

func setup(parent_unit: CharacterBody2D, parent_sprite: Node2D, ground: Polygon2D) -> void:
	unit = parent_unit
	sprite = parent_sprite
	ground_node = ground

	_setup_sprite_scale = Vector2(
		absf(sprite.scale.x) if sprite and absf(sprite.scale.x) > 0.001 else 1.0,
		absf(sprite.scale.y) if sprite and absf(sprite.scale.y) > 0.001 else 1.0
	)

	var track_node: CollisionPolygon2D = _find_track_shape(unit)
	if not track_node:
		return

	var poly: PackedVector2Array = track_node.polygon
	var is_flipped: bool = ("is_enemy" in unit and unit.is_enemy)
	var flip_axis_x: float = 0.0
	var use_sprite_flip_axis: bool = is_flipped and (sprite is Sprite2D)
	if use_sprite_flip_axis:
		var s2d := sprite as Sprite2D
		flip_axis_x = s2d.offset.x
		if not s2d.centered and s2d.texture:
			flip_axis_x += s2d.texture.get_width() * 0.5

	var local_poly: Array[Vector2] = []
	var min_x: float = 99999.0
	var max_x: float = -99999.0
	var min_y: float = 99999.0
	var max_y: float = -99999.0

	for pt in poly:
		var local_pt: Vector2 = unit.to_local(track_node.to_global(pt))
		if sprite and track_node.get_parent() == sprite:
			local_pt = Vector2(local_pt.x / _setup_sprite_scale.x, local_pt.y / _setup_sprite_scale.y)
		if is_flipped:
			local_pt.x = (2.0 * flip_axis_x - local_pt.x) if use_sprite_flip_axis else -local_pt.x

		local_poly.append(local_pt)
		if local_pt.x < min_x: min_x = local_pt.x
		if local_pt.x > max_x: max_x = local_pt.x
		if local_pt.y < min_y: min_y = local_pt.y
		if local_pt.y > max_y: max_y = local_pt.y

	com_offset = Vector2((min_x + max_x) * 0.5, lerpf(min_y, max_y, com_belly_ratio))
	track_half_length = maxf((max_x - min_x) * 0.5, 10.0)

	cached_track_points.clear()
	var track_ceiling_y: float = lerpf(min_y, max_y, 0.22)

	for j in range(local_poly.size()):
		var p1: Vector2 = local_poly[j]
		var p2: Vector2 = local_poly[(j + 1) % local_poly.size()]

		if p1.y < track_ceiling_y and p2.y < track_ceiling_y:
			continue

		var seg_len: float = p1.distance_to(p2)
		var steps: int = maxi(1, ceili(seg_len / EDGE_SAMPLE_STEP))
		for s in range(steps + 1):
			var candidate: Vector2 = p1.lerp(p2, float(s) / float(steps))
			if candidate.y < track_ceiling_y:
				continue

			var dup: bool = false
			for existing in cached_track_points:
				if existing.distance_squared_to(candidate) < 25.0:
					dup = true
					break
			if not dup:
				cached_track_points.append(candidate)

func _find_track_shape(node: Node) -> CollisionPolygon2D:
	if node.has_node("TrackShape") and node.get_node("TrackShape") is CollisionPolygon2D:
		return node.get_node("TrackShape") as CollisionPolygon2D
	if sprite and sprite.has_node("TrackShape") and sprite.get_node("TrackShape") is CollisionPolygon2D:
		return sprite.get_node("TrackShape") as CollisionPolygon2D
	for child in node.get_children():
		if child is CollisionPolygon2D:
			return child as CollisionPolygon2D
	return null

func apply_physics(delta: float, is_driving: bool) -> void:
	if not ground_node or not unit.data or cached_track_points.is_empty():
		return

	delta = minf(delta, 0.05)
	var sub_dt: float = delta / float(SUBSTEPS)

	var is_tank: bool = (unit.unit_type == unit.UnitType.TANK) if "unit_type" in unit else true
	var target_scale: float = maxf(unit.target_scale, 0.1)
	var move_dir: float = unit.move_dir
	var rot: float = sprite.rotation

	var gx_origin: float = ground_node.global_position.x
	var gy_origin: float = ground_node.global_position.y
	var inv_gx_scale: float = 1.0 / maxf(absf(ground_node.global_scale.x), 0.001)
	var com_world: Vector2 = unit.global_position + (com_offset * target_scale).rotated(rot)

	var eff_gravity: float = gravity * gravity_scale
	var scaled_half_len: float = track_half_length * target_scale
	var inertia_factor: float = tank_inertia_factor if is_tank else 2.4
	var inertia_sq: float = scaled_half_len * scaled_half_len * inertia_factor
	var max_w: float = tank_max_angular_speed if is_tank else 1.25
	var max_pitch: float = max_pitch_angle if is_tank else 0.75

	var slope_eps: float = 3.0 * target_scale
	var tread_slop: float = 0.75 * target_scale

	# 1. Steep-Slope Engine Cut-Out Logic
	var abs_rot: float = absf(rot)
	if is_stalled:
		_stall_cooldown_timer -= delta
		if _stall_cooldown_timer <= 0.0 and abs_rot <= stall_recover_angle:
			is_stalled = false
			_stall_overload_timer = 0.0
			engine_restarted.emit()
	else:
		if is_driving and abs_rot >= stall_angle:
			_stall_overload_timer += delta
			if _stall_overload_timer >= stall_overload_delay or abs_rot >= stall_angle + 0.10:
				is_stalled = true
				_stall_cooldown_timer = stall_restart_cooldown
				engine_stalled.emit()
		else:
			_stall_overload_timer = maxf(0.0, _stall_overload_timer - delta * 2.0)

	# 2. Target Tread Speed & Friction Coefficient
	var active_drive: bool = is_driving and not is_stalled
	var desired_hull_speed: float = 0.0
	var mu: float = brake_traction_mu

	if active_drive:
		var mud_drag: float = current_mud_sink_ratio * 0.25
		var uphill_load: float = maxf(0.0, -sin(rot * move_dir)) * 0.25
		desired_hull_speed = unit.data.move_speed * clampf(1.0 - mud_drag - uphill_load, 0.45, 1.0) * move_dir
		mu = maxf(0.35, drive_traction_mu - current_mud_sink_ratio * 0.35)
	elif is_stalled:
		desired_hull_speed = 0.0
		mu = skid_traction_mu

	var any_contact: bool = false
	var any_skidding: bool = false

	# --- SUB-STEPPED RIGID-BODY SOLVER ---
	for _step in range(SUBSTEPS):
		vertical_velocity += eff_gravity * sub_dt

		_c_pt.clear()
		_c_r.clear()
		_c_n.clear()
		_c_t.clear()

		for pt in cached_track_points:
			var r_world: Vector2 = ((pt - com_offset) * target_scale).rotated(rot)
			var p_world: Vector2 = com_world + r_world

			var local_x: float = (p_world.x - gx_origin) * inv_gx_scale
			var dirt_y: float = gy_origin + ground_node.get_exact_height(local_x)
			if p_world.y > dirt_y:
				var h_l: float = gy_origin + ground_node.get_exact_height(local_x - slope_eps * inv_gx_scale)
				var h_r: float = gy_origin + ground_node.get_exact_height(local_x + slope_eps * inv_gx_scale)
				var normal: Vector2 = Vector2(h_r - h_l, -2.0 * slope_eps).normalized()
				var tangent := Vector2(-normal.y, normal.x)

				_c_pt.append(pt)
				_c_r.append(r_world)
				_c_n.append(normal)
				_c_t.append(tangent)

		var c_count: int = _c_pt.size()
		if c_count > 0:
			any_contact = true
			_c_jn.resize(c_count)
			_c_jt.resize(c_count)
			_c_jn.fill(0.0)
			_c_jt.fill(0.0)

			var max_engine_impulse: float = (unit.data.move_speed * 6.5 * sub_dt) if active_drive else 999999.0
			var per_contact_drive_cap: float = max_engine_impulse / float(c_count)

			# 2A. Sequential Impulse Velocity Solver
			for _iter in range(VELOCITY_ITERS):
				for i in range(c_count):
					var r: Vector2 = _c_r[i]
					var n: Vector2 = _c_n[i]
					var t: Vector2 = _c_t[i]

					var vp_x: float = velocity_x - angular_velocity * r.y
					var vp_y: float = vertical_velocity + angular_velocity * r.x
					var vn: float = vp_x * n.x + vp_y * n.y
					var rn_cross: float = r.x * n.y - r.y * n.x
					var k_eff_n: float = 1.0 + (rn_cross * rn_cross) / inertia_sq

					var old_jn: float = _c_jn[i]
					var new_jn: float = maxf(0.0, old_jn + (-vn / k_eff_n))
					var delta_jn: float = new_jn - old_jn
					_c_jn[i] = new_jn

					var imp_nx: float = n.x * delta_jn
					var imp_ny: float = n.y * delta_jn
					velocity_x += imp_nx
					vertical_velocity += imp_ny
					angular_velocity += (r.x * imp_ny - r.y * imp_nx) / inertia_sq

					vp_x = velocity_x - angular_velocity * r.y
					vp_y = vertical_velocity + angular_velocity * r.x
					var vt: float = vp_x * t.x + vp_y * t.y
					var rt_cross: float = r.x * t.y - r.y * t.x
					var k_eff_t: float = 1.0 + (rt_cross * rt_cross) / inertia_sq

					var delta_jt: float = (desired_hull_speed - vt) / k_eff_t
					var max_fric: float = mu * _c_jn[i]
					if active_drive and (delta_jt * move_dir > 0.0):
						max_fric = minf(max_fric, per_contact_drive_cap)

					var old_jt: float = _c_jt[i]
					var new_jt: float = clampf(old_jt + delta_jt, -max_fric, max_fric)
					delta_jt = new_jt - old_jt
					_c_jt[i] = new_jt

					var imp_tx: float = t.x * delta_jt
					var imp_ty: float = t.y * delta_jt
					velocity_x += imp_tx
					vertical_velocity += imp_ty
					angular_velocity += (r.x * imp_ty - r.y * imp_tx) / inertia_sq

			for i in range(c_count):
				var r: Vector2 = _c_r[i]
				var t: Vector2 = _c_t[i]
				var vp_x: float = velocity_x - angular_velocity * r.y
				var vp_y: float = vertical_velocity + angular_velocity * r.x
				var slip: float = absf((vp_x * t.x + vp_y * t.y) - desired_hull_speed)
				if slip > 12.0 and (absf(_c_jt[i]) >= mu * _c_jn[i] * 0.95 or is_stalled):
					any_skidding = true
					break

			angular_velocity *= exp(-2.2 * sub_dt)
		else:
			var natural_fall: float = 0.30 * move_dir
			var air_diff: float = wrapf(natural_fall - rot, -PI, PI)
			angular_velocity += air_diff * 1.4 * sub_dt
			angular_velocity *= exp(-0.6 * sub_dt)

		angular_velocity = clampf(angular_velocity, -max_w, max_w)
		com_world.x += velocity_x * sub_dt
		com_world.y += vertical_velocity * sub_dt
		rot = clampf(rot + angular_velocity * sub_dt, -max_pitch, max_pitch)

		# 2B. Split-Impulse Position Solver
		if c_count > 0:
			for _p_iter in range(POSITION_ITERS):
				var left_pen: float = 0.0
				var right_pen: float = 0.0
				var has_left: bool = false
				var has_right: bool = false

				for i in range(c_count):
					var r_world: Vector2 = ((_c_pt[i] - com_offset) * target_scale).rotated(rot)
					var p_world: Vector2 = com_world + r_world
					var dirt_y: float = gy_origin + ground_node.get_exact_height((p_world.x - gx_origin) * inv_gx_scale)
					var pen_y: float = p_world.y - dirt_y
					if pen_y <= tread_slop:
						continue

					var n: Vector2 = _c_n[i]
					var rn_cross: float = r_world.x * n.y - r_world.y * n.x
					var k_eff: float = 1.0 + (rn_cross * rn_cross) / inertia_sq
					var corr: float = ((pen_y - tread_slop) * 0.45) / k_eff

					com_world += n * corr * 0.65
					var d_rot: float = ((rn_cross * corr) / inertia_sq) * pitch_projection_gain
					rot = clampf(rot + d_rot, -max_pitch, max_pitch)

					if r_world.x < -scaled_half_len * 0.25:
						has_left = true
						left_pen = maxf(left_pen, pen_y)
					elif r_world.x > scaled_half_len * 0.25:
						has_right = true
						right_pen = maxf(right_pen, pen_y)

				if has_left and has_right and (left_pen > tread_slop or right_pen > tread_slop):
					var d_rot_end: float = clampf(((left_pen - right_pen) / maxf(scaled_half_len * 2.0, 1.0)) * 0.25, -0.02, 0.02)
					rot = clampf(rot + d_rot_end, -max_pitch, max_pitch)

	is_skidding = any_skidding

	# Crush dirt once per frame under heavy tank treads
	if is_tank and any_contact and ground_node.has_method("crush_dirt"):
		var crush_thresh: float = 3.5 * target_scale
		for pt in cached_track_points:
			var p_world: Vector2 = com_world + ((pt - com_offset) * target_scale).rotated(rot)
			var dirt_y: float = gy_origin + ground_node.get_exact_height((p_world.x - gx_origin) * inv_gx_scale)
			var pen: float = p_world.y - dirt_y
			if pen > crush_thresh:
				ground_node.crush_dirt(p_world.x, minf((pen - crush_thresh) * 0.5, 4.0) * delta)

	# 3. Emergency Anti-Clip Only
	var hard_limit: float = hard_clip_margin * target_scale
	for _pass in range(2):
		var max_pen: float = 0.0
		var worst_left_pen: float = 0.0
		var worst_right_pen: float = 0.0

		for pt in cached_track_points:
			var r_world: Vector2 = ((pt - com_offset) * target_scale).rotated(rot)
			var p_world: Vector2 = com_world + r_world
			var dirt_y: float = gy_origin + ground_node.get_exact_height((p_world.x - gx_origin) * inv_gx_scale)
			var pen: float = p_world.y - dirt_y
			if pen > max_pen:
				max_pen = pen
			if r_world.x < 0.0:
				worst_left_pen = maxf(worst_left_pen, pen)
			else:
				worst_right_pen = maxf(worst_right_pen, pen)

		if max_pen <= hard_limit:
			break

		var d_rot: float = clampf(((worst_left_pen - worst_right_pen) / maxf(scaled_half_len * 2.0, 1.0)) * 0.5, -max_failsafe_step_rot, max_failsafe_step_rot)
		rot = clampf(rot + d_rot, -max_pitch, max_pitch)
		com_world.y -= (max_pen - hard_limit) * 0.65
		if vertical_velocity > 0.0:
			vertical_velocity *= 0.35
		angular_velocity *= 0.5

	unit.global_position = com_world - (com_offset * target_scale).rotated(rot)
	sprite.rotation = rot

	var final_deepest: float = 0.0
	for pt in cached_track_points:
		var p_world: Vector2 = unit.global_position + (pt * target_scale).rotated(rot)
		var dirt_y: float = gy_origin + ground_node.get_exact_height((p_world.x - gx_origin) * inv_gx_scale)
		var pen: float = p_world.y - dirt_y
		if pen > final_deepest:
			final_deepest = pen

	current_speed = velocity_x * move_dir
	unit.velocity = Vector2(velocity_x, vertical_velocity)
	current_mud_sink_ratio = clampf(final_deepest / (8.0 * target_scale), 0.0, 1.0)