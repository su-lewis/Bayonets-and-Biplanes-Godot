extends Node2D

@export_category("Lanes & Player Markers")
@export var ground_lanes: Array[Node2D] = []
@export var low_sky_lane: Node2D
@export var infantry_marker: Marker2D
@export var tank_marker: Marker2D
@export var plane_marker: Marker2D

@export_category("Enemy Markers")
@export var enemy_infantry_marker: Marker2D
@export var enemy_tank_marker: Marker2D
@export var enemy_plane_marker: Marker2D

@export_category("Debug")
@export var debug_click_craters: bool = true

var ordered_lanes: Array[Node2D] = []
var lane_sub_indexes: Dictionary = {}
var _min_lane_y: float = 300.0
var _max_lane_y: float = 980.0

func _ready() -> void:
	y_sort_enabled = true
	ordered_lanes.clear()

	for lane in ground_lanes:
		if not is_instance_valid(lane):
			continue
		lane.y_sort_enabled = true
		ordered_lanes.append(lane)

	# Sort lanes from screen bottom (largest Y) to screen top (smallest Y)
	# Index 0 = BOT, Index 1 = MID, Index 2 = TOP
	ordered_lanes.sort_custom(func(a, b): return a.global_position.y > b.global_position.y)

	if not ordered_lanes.is_empty():
		_min_lane_y = ordered_lanes[ordered_lanes.size() - 1].global_position.y
		var bottom_lane: Node2D = ordered_lanes[0]
		var bottom_ground: Node = bottom_lane.get_node_or_null("DestructibleGround")
		var thickness: float = bottom_ground.lane_thickness if (bottom_ground and "lane_thickness" in bottom_ground) else 250.0
		_max_lane_y = bottom_lane.global_position.y + thickness

	for i in range(ordered_lanes.size()):
		lane_sub_indexes[i] = 0

	SignalBus.spawn_unit_requested.connect(_on_spawn_unit_requested)

func _get_spawn_marker(facility: UnitData.SpawnFacility, is_enemy_team: bool) -> Marker2D:
	if is_enemy_team:
		match facility:
			UnitData.SpawnFacility.FACTORY: return enemy_tank_marker
			UnitData.SpawnFacility.HANGAR: return enemy_plane_marker
			_: return enemy_infantry_marker
	else:
		match facility:
			UnitData.SpawnFacility.FACTORY: return tank_marker
			UnitData.SpawnFacility.HANGAR: return plane_marker
			_: return infantry_marker

func _on_spawn_unit_requested(unit_data: UnitData, is_enemy_team: bool, target_lane_name: String = "BOT") -> void:
	if not unit_data or not unit_data.scene or ordered_lanes.is_empty():
		return

	var spawn_point: Marker2D = _get_spawn_marker(unit_data.spawn_facility, is_enemy_team)
	if not is_instance_valid(spawn_point):
		push_warning("Missing spawn marker for facility %s (enemy=%s)" % [unit_data.spawn_facility, is_enemy_team])
		return

	# 1. Air Units
	if unit_data.is_flying:
		if not is_instance_valid(low_sky_lane):
			push_error("Low Sky Lane not assigned in Inspector!")
			return
		var new_plane := unit_data.scene.instantiate() as BaseUnit
		new_plane.data = unit_data
		new_plane.is_enemy = is_enemy_team
		new_plane.position = low_sky_lane.to_local(Vector2(spawn_point.global_position.x, low_sky_lane.global_position.y))
		low_sky_lane.add_child(new_plane)
		return

	# 2. Ground Units & Squads
	var base_lane_idx: int = 0
	match target_lane_name:
		"TOP": base_lane_idx = clampi(2, 0, ordered_lanes.size() - 1)
		"MID": base_lane_idx = clampi(1, 0, ordered_lanes.size() - 1)
		_: base_lane_idx = 0

	var sub_offsets: Array[float] = [30.0, 60.0, 90.0]
	var infantry_y_offset: float = 0.0
	var assigned_sub_lane: int = 0

	if not unit_data.is_vehicle:
		assigned_sub_lane = lane_sub_indexes.get(base_lane_idx, 0)
		infantry_y_offset = sub_offsets[assigned_sub_lane]
		lane_sub_indexes[base_lane_idx] = (assigned_sub_lane + 1) % 3

	for i in range(unit_data.squad_size):
		var new_unit := unit_data.scene.instantiate() as BaseUnit
		new_unit.data = unit_data
		new_unit.is_enemy = is_enemy_team

		var lane_idx: int = base_lane_idx
		var final_y_offset: float = infantry_y_offset
		var x_stagger: float = float(i) * 45.0 * (-1.0 if is_enemy_team else 1.0)

		if unit_data.is_vehicle:
			final_y_offset = 0.0
			new_unit.is_infantry = false
			if unit_data.squad_size > 1:
				lane_idx = (base_lane_idx + i) % ordered_lanes.size()
				x_stagger = 0.0
		else:
			new_unit.is_infantry = true
			new_unit.infantry_sub_lane = assigned_sub_lane

		var chosen_lane: Node2D = ordered_lanes[lane_idx]
		var world_spawn: Vector2 = spawn_point.global_position - Vector2(x_stagger, 0.0)

		# Initialize BEFORE add_child so _ready() sees exact position, bounds & team
		new_unit.lane_id = lane_idx
		new_unit.perspective_min_y = _min_lane_y
		new_unit.perspective_max_y = _max_lane_y
		new_unit.position = chosen_lane.to_local(world_spawn)
		new_unit.start_x = world_spawn.x
		new_unit.start_y_for_scale = world_spawn.y
		new_unit.target_lane_y = chosen_lane.global_position.y + final_y_offset

		chosen_lane.add_child(new_unit)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		var mouse_pos: Vector2 = get_global_mouse_position()
		var clicked_lane: Node2D = null

		for lane in ordered_lanes:
			var ground_node := lane.get_node_or_null("DestructibleGround")
			if ground_node:
				var top_edge: float = lane.global_position.y + ground_node.base_ground_level
				var bottom_edge: float = top_edge + ground_node.lane_thickness
				if mouse_pos.y >= top_edge and mouse_pos.y <= bottom_edge:
					clicked_lane = lane
					break

		if clicked_lane:
			SignalBus.ground_clicked.emit()
			if debug_click_craters and clicked_lane.has_node("DestructibleGround"):
				clicked_lane.get_node("DestructibleGround").blow_crater(mouse_pos.x, 120, 40.0)