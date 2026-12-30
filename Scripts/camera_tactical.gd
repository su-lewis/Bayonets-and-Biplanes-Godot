extends Camera2D

@export_category("Panning & Movement")
@export var max_pan_speed: float = 3500.0
@export var pan_friction: float = 18.0
@export var edge_margin: float = 55.0
@export var edge_pan_acceleration: float = 20.0

@export_category("Zooming & Layout")
@export var zoom_default: float = 0.6        # Zoomed-out view
@export var zoom_in_level: float = 1.0       # Zoomed-in view
@export var zoom_speed: float = 0.1
@export var ui_panel_height: float = 100.0   # 100px UI panel at screen bottom
@export var world_bottom_edge: float = 980.0 # Absolute bottom Y of BottomLane

@export_category("Bounds & Quick Jumps (Q & E)")
@export var min_x_bound: float = 0.0
@export var max_x_bound: float = 13500.0

var current_velocity_x: float = 0.0
var is_initialized: bool = false

func _ready() -> void:
	limit_left = int(min_x_bound)
	limit_right = int(max_x_bound)
	Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)
	get_viewport().size_changed.connect(_on_viewport_resized)

	zoom = Vector2(zoom_in_level, zoom_in_level)
	_align_camera(zoom.x)
	_clamp_x()
	is_initialized = true

func _on_viewport_resized() -> void:
	if is_initialized:
		_align_camera(zoom.x)
		_clamp_x()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		var target_zoom_val: float = zoom.x
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			target_zoom_val += zoom_speed
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			target_zoom_val -= zoom_speed

		target_zoom_val = clampf(target_zoom_val, zoom_default, zoom_in_level)
		if target_zoom_val != zoom.x:
			_zoom_at_cursor(target_zoom_val)

func _zoom_at_cursor(new_zoom_val: float) -> void:
	var viewport_size: Vector2 = get_viewport_rect().size
	var mouse_screen_x: float = get_viewport().get_mouse_position().x - (viewport_size.x * 0.5)
	var mouse_world_x: float = global_position.x + (mouse_screen_x / zoom.x)

	zoom = Vector2(new_zoom_val, new_zoom_val)
	_align_camera(new_zoom_val)
	global_position.x = mouse_world_x - (mouse_screen_x / zoom.x)
	_clamp_x()

func _align_camera(current_zoom: float) -> void:
	var half_h: float = get_viewport_rect().size.y * 0.5
	var screen_center_to_ui_top: float = half_h - ui_panel_height
	global_position.y = world_bottom_edge - (screen_center_to_ui_top / current_zoom)

func _clamp_x() -> void:
	var half_view_w: float = (get_viewport_rect().size.x * 0.5) / maxf(zoom.x, 0.01)
	var min_center: float = min_x_bound + half_view_w
	var max_center: float = max_x_bound - half_view_w
	if min_center > max_center:
		global_position.x = (min_x_bound + max_x_bound) * 0.5
	else:
		global_position.x = clampf(global_position.x, min_center, max_center)

func _is_action_or_key_pressed(action: StringName, key: Key) -> bool:
	if InputMap.has_action(action):
		return Input.is_action_pressed(action)
	return Input.is_key_pressed(key)

func _process(delta: float) -> void:
	if not is_initialized:
		return

	# 1. Quick Jumps
	if _is_action_or_key_pressed(&"jump_home", KEY_Q):
		global_position.x = min_x_bound
		current_velocity_x = 0.0
		_clamp_x()
		return
	elif _is_action_or_key_pressed(&"jump_enemy", KEY_E):
		global_position.x = max_x_bound
		current_velocity_x = 0.0
		_clamp_x()
		return

	# 2. Keyboard Panning
	var key_direction: float = 0.0
	if _is_action_or_key_pressed(&"pan_right", KEY_D):
		key_direction += 1.0
	if _is_action_or_key_pressed(&"pan_left", KEY_A):
		key_direction -= 1.0

	if key_direction != 0.0:
		current_velocity_x = lerpf(current_velocity_x, key_direction * max_pan_speed, 25.0 * delta)
	else:
		# 3. Edge Panning & Momentum Slide
		var edge_direction: float = _get_edge_pan_direction()
		if edge_direction != 0.0:
			current_velocity_x = lerpf(current_velocity_x, edge_direction * max_pan_speed, edge_pan_acceleration * delta)
		else:
			current_velocity_x = lerpf(current_velocity_x, 0.0, pan_friction * delta)

	global_position.x += current_velocity_x * delta
	var prev_x: float = global_position.x
	_clamp_x()
	if global_position.x != prev_x:
		current_velocity_x = 0.0

func _get_edge_pan_direction() -> float:
	var mouse_pos: Vector2 = get_viewport().get_mouse_position()
	var screen_size: Vector2 = get_viewport_rect().size
	# Don't edge-pan while interacting with the bottom HUD panel
	if mouse_pos.y >= screen_size.y - ui_panel_height:
		return 0.0

	var safe_margin: float = maxf(edge_margin, 1.0)
	if mouse_pos.x >= screen_size.x - safe_margin:
		var depth: float = mouse_pos.x - (screen_size.x - safe_margin)
		return clampf(depth / safe_margin, 0.0, 1.0)
	elif mouse_pos.x <= safe_margin:
		var depth: float = safe_margin - mouse_pos.x
		return -clampf(depth / safe_margin, 0.0, 1.0)

	return 0.0