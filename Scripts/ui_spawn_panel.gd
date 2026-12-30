extends CanvasLayer

@export_category("Unit Roster Data")
@export var rifleman_data: UnitData
@export var tank_data: UnitData
@export var biplane_data: UnitData

@onready var state_a_recruitment = $Control/StateARecruitment
@onready var state_b_garrison = $Control/StateBGarrison

# State A Nodes (Recruitment)
@onready var label_war_bonds = $Control/StateARecruitment/WarBondsLabel
@onready var btn_lane_selector = $Control/StateARecruitment/LaneSelectorButton
@onready var btn_rifleman = $Control/StateARecruitment/UnitQueueScroll/UnitQueue/RiflemanButton
@onready var btn_tank = $Control/StateARecruitment/UnitQueueScroll/UnitQueue/TankButton
@onready var btn_plane = $Control/StateARecruitment/UnitQueueScroll/UnitQueue/PlaneButton

# State B Nodes (Garrison Management)
@onready var label_trench_info = $Control/StateBGarrison/LeftColumn/TrenchInfoLabel
@onready var label_garrison_desc = $Control/StateBGarrison/MiddleColumn/GarrisonDescLabel
@onready var btn_advance = $Control/StateBGarrison/RightColumn/AdvanceButton
@onready var btn_fall_back = $Control/StateBGarrison/RightColumn/FallBackButton
@onready var btn_close_garrison = $Control/StateBGarrison/LeftColumn/CloseButton

enum HUDState { RECRUITMENT, GARRISON }
var current_state: HUDState = HUDState.RECRUITMENT
var current_lane: String = "MID"
var active_selected_trench: Node2D = null

var cooldowns: Dictionary = {}
var _button_base_labels: Dictionary = {}

func _ready() -> void:
	if GameManager:
		GameManager.war_bonds_changed.connect(_on_war_bonds_changed)
		_on_war_bonds_changed(GameManager.war_bonds)

	_bind_spawn_button(btn_rifleman, rifleman_data)
	_bind_spawn_button(btn_tank, tank_data)
	_bind_spawn_button(btn_plane, biplane_data)

	if btn_lane_selector:
		btn_lane_selector.pressed.connect(_on_lane_selector_pressed)
		btn_lane_selector.text = "[LANE: " + current_lane + "]"

	if btn_advance:
		btn_advance.pressed.connect(_on_advance_pressed)
	if btn_fall_back:
		btn_fall_back.pressed.connect(_on_fallback_pressed)
	if btn_close_garrison:
		btn_close_garrison.pressed.connect(_switch_to_recruitment_state)

	if SignalBus:
		SignalBus.trench_selected.connect(_on_trench_selected)
		SignalBus.ground_clicked.connect(_switch_to_recruitment_state)

	_switch_to_recruitment_state()

func _bind_spawn_button(button: Button, data: UnitData) -> void:
	if not button or not data:
		return
	var base_label: String = "%s ($%d)" % [data.unit_name, data.cost]
	_button_base_labels[button] = base_label
	button.text = base_label
	button.pressed.connect(_on_spawn_button_pressed.bind(data, button))

func _process(delta: float) -> void:
	for btn in cooldowns.keys():
		if not is_instance_valid(btn):
			cooldowns.erase(btn)
			continue
		cooldowns[btn] -= delta
		if cooldowns[btn] <= 0.0:
			btn.disabled = false
			btn.text = _button_base_labels.get(btn, btn.text)
			cooldowns.erase(btn)
		else:
			btn.text = "%s (%.1fs)" % [_button_base_labels.get(btn, ""), cooldowns[btn]]

func _on_war_bonds_changed(new_count: int) -> void:
	if label_war_bonds:
		label_war_bonds.text = "War Bonds: " + str(new_count)

func _on_spawn_button_pressed(data: UnitData, button: Button) -> void:
	if GameManager and GameManager.spend_war_bonds(data.cost):
		SignalBus.spawn_unit_requested.emit(data, false, current_lane)
		cooldowns[button] = 5.0
		button.disabled = true
	else:
		print("Not enough War Bonds! Need: ", data.cost)

func _on_lane_selector_pressed() -> void:
	if current_lane == "TOP":
		current_lane = "MID"
	elif current_lane == "MID":
		current_lane = "BOT"
	else:
		current_lane = "TOP"

	if btn_lane_selector:
		btn_lane_selector.text = "[LANE: " + current_lane + "]"

	_switch_to_recruitment_state()

func _on_trench_selected(trench_node: Node2D) -> void:
	if not is_instance_valid(trench_node):
		return
	active_selected_trench = trench_node
	current_state = HUDState.GARRISON

	if state_a_recruitment:
		state_a_recruitment.hide()
	if state_b_garrison:
		state_b_garrison.show()

	var lane_names: Array[String] = ["BOT", "MID", "TOP"]
	var lane_label: String = current_lane
	if "lane_id" in trench_node:
		lane_label = lane_names[clampi(trench_node.lane_id, 0, lane_names.size() - 1)]

	if label_trench_info:
		label_trench_info.text = "[" + lane_label + ": FRONTLINE]"
	if label_garrison_desc:
		if trench_node.has_method("get_live_occupant_count"):
			label_garrison_desc.text = "Occupants: %d / %d" % [trench_node.get_live_occupant_count(), trench_node.max_garrison]
		else:
			label_garrison_desc.text = "Garrison: Holding Line"

func _switch_to_recruitment_state() -> void:
	current_state = HUDState.RECRUITMENT
	active_selected_trench = null

	if state_b_garrison:
		state_b_garrison.hide()
	if state_a_recruitment:
		state_a_recruitment.show()

func _on_advance_pressed() -> void:
	if is_instance_valid(active_selected_trench) and active_selected_trench.has_method("order_advance"):
		active_selected_trench.order_advance()
	_switch_to_recruitment_state()

func _on_fallback_pressed() -> void:
	if is_instance_valid(active_selected_trench) and active_selected_trench.has_method("order_fallback"):
		active_selected_trench.order_fallback()
	_switch_to_recruitment_state()