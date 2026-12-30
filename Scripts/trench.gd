extends Area2D
class_name Trench

@export var max_garrison: int = 3
@export var lane_id: int = 0

var current_occupants: Array[BaseUnit] = []
var owner_is_enemy: bool = false

func _ready() -> void:
	input_pickable = true
	modulate.a = 0.0 # Starts invisible, Sapper fades it in!
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		SignalBus.trench_selected.emit(self)
		get_viewport().set_input_as_handled()

func _on_body_entered(body: Node2D) -> void:
	if not (body is BaseUnit) or not body.data:
		return
	if body.data.is_vehicle or body.data.is_flying:
		return
	if body.is_enemy != owner_is_enemy or body.lane_id != lane_id:
		return

	_prune_occupants()
	if current_occupants.size() < max_garrison and not (body in current_occupants):
		current_occupants.append(body)
		body.current_state = BaseUnit.State.GARRISONED

func _on_body_exited(body: Node2D) -> void:
	if body in current_occupants:
		current_occupants.erase(body)

func _prune_occupants() -> void:
	for i in range(current_occupants.size() - 1, -1, -1):
		if not is_instance_valid(current_occupants[i]) or current_occupants[i].is_queued_for_deletion():
			current_occupants.remove_at(i)

func get_live_occupant_count() -> int:
	_prune_occupants()
	return current_occupants.size()

func order_advance() -> void:
	_prune_occupants()
	for unit in current_occupants:
		unit.current_state = BaseUnit.State.LANE_PUSH
	current_occupants.clear()

func order_fallback() -> void:
	_prune_occupants()
	for unit in current_occupants:
		# Releases garrisoned units; swap in a dedicated RETREAT state when you add one.
		unit.current_state = BaseUnit.State.LANE_PUSH
	current_occupants.clear()