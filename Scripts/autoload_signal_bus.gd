extends Node

@warning_ignore("unused_signal")
signal spawn_unit_requested(data: UnitData, is_enemy: bool, lane_name: String)
@warning_ignore("unused_signal")
signal build_trench_requested(click_pos: Vector2, lane: Node2D)
@warning_ignore("unused_signal")
signal artillery_requested(click_pos: Vector2, lane: Node2D)
@warning_ignore("unused_signal")
signal trench_selected(trench: Node2D)
@warning_ignore("unused_signal")
signal ground_clicked