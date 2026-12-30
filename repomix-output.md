This file is a merged representation of a subset of the codebase, containing specifically included files and files not matching ignore patterns, combined into a single document by Repomix.

# File Summary

## Purpose
This file contains a packed representation of a subset of the repository's contents that is considered the most important context.
It is designed to be easily consumable by AI systems for analysis, code review,
or other automated processes.

## File Format
The content is organized as follows:
1. This summary section
2. Repository information
3. Directory structure
4. Repository files (if enabled)
5. Multiple file entries, each consisting of:
  a. A header with the file path (## File: path/to/file)
  b. The full contents of the file in a code block

## Usage Guidelines
- This file should be treated as read-only. Any changes should be made to the
  original repository files, not this packed version.
- When processing this file, use the file path to distinguish
  between different files in the repository.
- Be aware that this file may contain sensitive information. Handle it with
  the same level of security as you would the original repository.

## Notes
- Some files may have been excluded based on .gitignore rules and Repomix's configuration
- Binary files are not included in this packed representation. Please refer to the Repository Structure section for a complete list of file paths, including binary files
- Only files matching these patterns are included: project.godot, **/*.gd, **/*.tscn, **/*.tres
- Files matching these patterns are excluded: **/*.import, .godot/**
- Files matching patterns in .gitignore are excluded
- Files matching default ignore patterns are excluded
- Files are sorted by Git change count (files with more changes are at the bottom)

# Directory Structure
```
Assets/
RawAssets/
  Artstyle/
  kraFiles/
Scenes/
  battlefield_antfarm.tscn
  battlefield.tscn
  british_barracks.tscn
  british_factory.tscn
  german_barracks.tscn
  german_factory.tscn
  HUD.tscn
  lanes.tscn
  sky_day.tscn
  town_backdrop.tscn
  trench.tscn
Scripts/
  autoload_combat_resolver.gd
  autoload_game_manager.gd
  autoload_signal_bus.gd
  camera_tactical.gd
  destructible_ground.gd
  spawner_player.gd
  terrain_uv_sync.gd
  trench.gd
  ui_spawn_panel.gd
  unit_base.gd
  unit_data.gd
  vehicle_physics.gd
  weapon_data.gd
Units/
  british_fighterplane_base.tres
  british_heavytank_base.tres
  british_rifleman_base_gun.tres
  british_rifleman_base.tres
  unit_biplane.tscn
  unit_field_artillery.tscn
  unit_mark1_tank.tscn
  unit_rifleman.tscn
project.godot
```

# Files

## File: Scenes/battlefield_antfarm.tscn
```
[gd_scene format=3 uid="uid://dw6sw20vy583w"]

[ext_resource type="Script" uid="uid://e3yujneju6ko" path="res://Scripts/spawner_player.gd" id="1_bg7d3"]
[ext_resource type="Script" uid="uid://cwd6xiasx3g25" path="res://Scripts/camera_tactical.gd" id="2_aa5e5"]
[ext_resource type="PackedScene" uid="uid://byjlil1ks0v0v" path="res://Scenes/HUD.tscn" id="3_qk18c"]
[ext_resource type="Resource" uid="uid://drglq2fftdts2" path="res://Units/british_rifleman_base.tres" id="4_7s4ns"]
[ext_resource type="Resource" uid="uid://dodwi82mr4twc" path="res://Units/british_heavytank_base.tres" id="5_car6p"]
[ext_resource type="Resource" uid="uid://wxrai30fo7wb" path="res://Units/british_fighterplane_base.tres" id="6_igd6m"]
[ext_resource type="PackedScene" uid="uid://co5om32rq3ld2" path="res://Scenes/sky_day.tscn" id="7_ygknb"]
[ext_resource type="PackedScene" uid="uid://dwukwcjpnfk52" path="res://Scenes/town_backdrop.tscn" id="8_we6rj"]
[ext_resource type="Texture2D" uid="uid://cby62crhgvjen" path="res://Assets/mud_toplane.png" id="9_soomd"]
[ext_resource type="Texture2D" uid="uid://cdae6o23vflnm" path="res://Assets/mud_middlelane.png" id="10_vkk8p"]
[ext_resource type="Texture2D" uid="uid://xupfnrlyb0xq" path="res://Assets/mud_bottomlane.png" id="11_3lfus"]
[ext_resource type="PackedScene" uid="uid://wv5sw6af01mr" path="res://Scenes/british_factory.tscn" id="12_mekri"]
[ext_resource type="PackedScene" uid="uid://bucr1vu21msgf" path="res://Scenes/british_barracks.tscn" id="13_a514o"]
[ext_resource type="PackedScene" uid="uid://dwrbl01kov4vl" path="res://Scenes/german_factory.tscn" id="14_n8ivt"]
[ext_resource type="PackedScene" uid="uid://l8ww7t5oq1s5" path="res://Scenes/german_barracks.tscn" id="15_uhitf"]

[node name="Battlefield" type="Node2D" unique_id=1725853040 node_paths=PackedStringArray("ground_lanes", "low_sky_lane", "infantry_marker", "tank_marker", "plane_marker")]
script = ExtResource("1_bg7d3")
ground_lanes = [NodePath("Lanes/TopLane"), NodePath("Lanes/MiddleLane"), NodePath("Lanes/BottomLane")]
low_sky_lane = NodePath("Lanes/LowSky")
infantry_marker = NodePath("british_barracks/InfantryMarker")
tank_marker = NodePath("british_factory/TankMarker")
plane_marker = NodePath("british_factory/PlaneMarker")

[node name="Camera2D" type="Camera2D" parent="." unique_id=1640978505]
position = Vector2(960, 540)
limit_left = 0
limit_right = 20000
limit_smoothed = true
editor_draw_limits = true
script = ExtResource("2_aa5e5")
world_bottom_edge = 990.0

[node name="HUD" parent="." unique_id=1251239764 instance=ExtResource("3_qk18c")]
rifleman_data = ExtResource("4_7s4ns")
tank_data = ExtResource("5_car6p")
biplane_data = ExtResource("6_igd6m")

[node name="sky_day" parent="." unique_id=712210724 instance=ExtResource("7_ygknb")]
layer = -10
scroll_ignore_camera_zoom = false

[node name="ParallaxLayer" parent="sky_day" index="0" unique_id=2055026763]
z_index = -10
motion_scale = Vector2(0.1, 1)

[node name="SkyDay" parent="sky_day/ParallaxLayer" index="0" unique_id=956951949]
z_index = -10
position = Vector2(0, -1080)

[node name="town_backdrop" parent="." unique_id=13792386 instance=ExtResource("8_we6rj")]

[node name="Lanes" type="Node2D" parent="." unique_id=1440200053]
y_sort_enabled = true

[node name="TopLane" type="Node2D" parent="Lanes" unique_id=1140387156]
y_sort_enabled = true
position = Vector2(0, 400)

[node name="ColorRect" type="ColorRect" parent="Lanes/TopLane" unique_id=757284429]
z_index = -5
offset_top = -440.0
offset_right = 12844.0
offset_bottom = -90.0
color = Color(0.1764706, 0.7764706, 0.84313726, 1)

[node name="Sprite2D" type="Sprite2D" parent="Lanes/TopLane" unique_id=109158833]
visible = false
z_index = -5
texture_filter = 4
texture_repeat = 2
scale = Vector2(0.25, 0.25)
texture = ExtResource("9_soomd")
centered = false
region_enabled = true
region_rect = Rect2(0, 0, 15360, 900)

[node name="MiddleLane" type="Node2D" parent="Lanes" unique_id=47691978]
y_sort_enabled = true
position = Vector2(0, 600)

[node name="ColorRect" type="ColorRect" parent="Lanes/MiddleLane" unique_id=1607456962]
z_index = -5
offset_top = -290.0
offset_right = 12844.0
offset_bottom = 60.0
color = Color(0.06348172, 0.6545185, 0.6638767, 1)

[node name="Sprite2D" type="Sprite2D" parent="Lanes/MiddleLane" unique_id=1722756413]
visible = false
z_index = -5
texture_filter = 4
texture_repeat = 2
scale = Vector2(0.25, 0.25)
texture = ExtResource("10_vkk8p")
centered = false
region_enabled = true
region_rect = Rect2(0, 0, 15360, 1020)

[node name="BottomLane" type="Node2D" parent="Lanes" unique_id=639358213]
y_sort_enabled = true
position = Vector2(0, 830)

[node name="ColorRect" type="ColorRect" parent="Lanes/BottomLane" unique_id=1106516958]
z_index = -5
offset_top = -170.0
offset_right = 12844.0
offset_bottom = 180.0
color = Color(0.22745098, 0.3137255, 0.94509804, 1)

[node name="Sprite2D" type="Sprite2D" parent="Lanes/BottomLane" unique_id=1923460580]
visible = false
z_index = -5
texture_filter = 4
texture_repeat = 2
scale = Vector2(0.25, 0.25)
texture = ExtResource("11_3lfus")
centered = false
region_enabled = true
region_rect = Rect2(0, 0, 15360, 640)

[node name="HighSky" type="Node2D" parent="Lanes" unique_id=209862521]
position = Vector2(836, -567)

[node name="LowSky" type="Node2D" parent="Lanes" unique_id=567414128]
position = Vector2(820, -275)

[node name="british_factory" parent="." unique_id=462115179 instance=ExtResource("12_mekri")]
z_index = -1
position = Vector2(748, 72)
script = null

[node name="british_barracks" parent="." unique_id=2036913953 instance=ExtResource("13_a514o")]
z_index = -1
position = Vector2(417, 641)

[node name="german_factory" parent="." unique_id=613772518 instance=ExtResource("14_n8ivt")]
z_index = -1
position = Vector2(11981.999, 360)
flip_h = true
script = null

[node name="german_barracks" parent="." unique_id=622011566 instance=ExtResource("15_uhitf")]
z_index = -1
position = Vector2(12389, 792)
flip_h = true

[editable path="sky_day"]
[editable path="british_factory"]
[editable path="british_barracks"]
[editable path="german_factory"]
[editable path="german_barracks"]
```

## File: Scenes/german_barracks.tscn
```
[gd_scene format=3 uid="uid://l8ww7t5oq1s5"]

[ext_resource type="PackedScene" uid="uid://bucr1vu21msgf" path="res://Scenes/british_barracks.tscn" id="1_jp7d2"]

[node name="Barracks" unique_id=2036913953 instance=ExtResource("1_jp7d2")]
```

## File: Scenes/german_factory.tscn
```
[gd_scene format=3 uid="uid://dwrbl01kov4vl"]

[ext_resource type="PackedScene" uid="uid://wv5sw6af01mr" path="res://Scenes/british_factory.tscn" id="1_3idqh"]

[node name="Factory" unique_id=462115179 instance=ExtResource("1_3idqh")]
```

## File: Scenes/town_backdrop.tscn
```
[gd_scene format=3 uid="uid://dwukwcjpnfk52"]

[node name="TownParallax" type="Parallax2D" unique_id=13792386]
visible = false
scroll_scale = Vector2(0.01, 0.01)
repeat_size = Vector2(480, 0)
repeat_times = 4

[node name="TownBackdrop" type="Sprite2D" parent="." unique_id=213946980]
position = Vector2(960, 213)
scale = Vector2(0.25, 0.25)
centered = false
```

## File: Scripts/autoload_combat_resolver.gd
```
extends Node

func calculate_damage(base_damage: float, pen_mm: float, armor_mm: float, is_vital_hit: bool) -> float:
	var final_damage = base_damage
	
	# Vital hits simulate heart/headshots
	if is_vital_hit:
		final_damage *= 3.0 
		
	# Armor vs Penetration Math
	if pen_mm >= armor_mm:
		return final_damage # Clean penetration
	elif pen_mm >= (armor_mm * 0.5):
		return final_damage * 0.3 # Partial spalling / bruising
	else:
		return 0.0 # Ricochet / completely absorbed by armor
```

## File: Scripts/terrain_uv_sync.gd
```
extends Polygon2D

func _ready() -> void:
	var collider: CollisionPolygon2D = $"../GroundCollider"
	if collider:
		polygon = collider.polygon
		uv = polygon
	
	# Shrinks repeating 4K textures to fit 1080p
	texture_scale = Vector2(2.0, 2.0)
	texture_offset = Vector2.ZERO
```

## File: Scripts/trench.gd
```
extends Area2D
class_name Trench

@export var max_garrison: int = 3
var current_occupants: Array = []
var owner_is_enemy: bool = false

func _ready() -> void:
	modulate.a = 0.0 # Starts invisible, Sapper fades it in!
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body is BaseUnit and not body.data.is_vehicle:
		if body.is_enemy == owner_is_enemy:
			if current_occupants.size() < max_garrison:
				current_occupants.append(body)
				body.current_state = BaseUnit.State.GARRISONED

func _on_body_exited(body: Node2D) -> void:
	if body in current_occupants:
		current_occupants.erase(body)
```

## File: Scripts/weapon_data.gd
```
extends Resource
class_name WeaponData

@export var weapon_name: String = "Vickers MG"
@export var damage: float = 15.0
@export var penetration_mm: float = 8.0 # Standard rifle rounds
@export var attack_range: float = 180.0
@export var fire_rate: float = 0.2 # Shoots 5 times a second

@export_category("Ballistics")
@export var base_accuracy: float = 0.85 # 85% chance to hit while still
@export var moving_accuracy_penalty: float = 0.40 # Drops accuracy by 40% if walking
@export var vital_hit_chance: float = 0.10 # 10% chance to hit a vital organ for massive damage
```

## File: Units/british_fighterplane_base.tres
```
[gd_resource type="Resource" script_class="UnitData" format=3 uid="uid://wxrai30fo7wb"]

[ext_resource type="PackedScene" uid="uid://btyrqyd1nqxh4" path="res://Units/unit_biplane.tscn" id="1_5mdia"]
[ext_resource type="Script" uid="uid://b87yc5bakb8f2" path="res://Scripts/unit_data.gd" id="2_v0uhp"]

[resource]
script = ExtResource("2_v0uhp")
unit_name = null
scene = ExtResource("1_5mdia")
cost = 120
spawn_facility = 2
max_hp = null
damage = null
attack_cooldown = null
attack_range = null
move_speed = 200.0
walk_out_distance = 0.0
is_flying = true
metadata/_custom_type_script = "uid://b87yc5bakb8f2"
```

## File: Units/british_rifleman_base_gun.tres
```
[gd_resource type="Resource" script_class="WeaponData" format=3 uid="uid://ckpp40ft2g4n4"]

[ext_resource type="Script" uid="uid://bdu86v8s5pi4l" path="res://Scripts/weapon_data.gd" id="1_42rvi"]

[resource]
script = ExtResource("1_42rvi")
weapon_name = "SMLE Mk III"
attack_range = 160.0
fire_rate = 1.2
vital_hit_chance = 0.15
metadata/_custom_type_script = "uid://bdu86v8s5pi4l"
```

## File: Units/british_rifleman_base.tres
```
[gd_resource type="Resource" script_class="UnitData" format=3 uid="uid://drglq2fftdts2"]

[ext_resource type="PackedScene" uid="uid://qw5uyunj3o2f" path="res://Units/unit_rifleman.tscn" id="1_0thwx"]
[ext_resource type="Script" uid="uid://b87yc5bakb8f2" path="res://Scripts/unit_data.gd" id="2_ul73o"]
[ext_resource type="Script" uid="uid://bdu86v8s5pi4l" path="res://Scripts/weapon_data.gd" id="3_k2x40"]
[ext_resource type="Resource" uid="uid://ckpp40ft2g4n4" path="res://Units/british_rifleman_base_gun.tres" id="4_7cwkl"]

[resource]
script = ExtResource("2_ul73o")
scene = ExtResource("1_0thwx")
cost = 75
squad_size = 5
max_hp = 80.0
weapons = Array[ExtResource("3_k2x40")]([ExtResource("4_7cwkl")])
metadata/_custom_type_script = "uid://b87yc5bakb8f2"
```

## File: Scenes/sky_day.tscn
```
[gd_scene format=3 uid="uid://co5om32rq3ld2"]

[node name="sky_day" type="ParallaxBackground" unique_id=712210724]
layer = -1
scroll_ignore_camera_zoom = true

[node name="ParallaxLayer" type="ParallaxLayer" parent="." unique_id=2055026763]
motion_scale = Vector2(0.3, 0)
motion_mirroring = Vector2(3840, 0)
```

## File: Scripts/autoload_game_manager.gd
```
extends Node

signal war_bonds_changed(new_count: int)

var war_bonds: int = 0:
	set(value):
		war_bonds = maxi(0, value) 
		war_bonds_changed.emit(war_bonds)

func _ready() -> void:
	var bond_timer = Timer.new()
	bond_timer.wait_time = 1.0
	bond_timer.timeout.connect(func(): add_war_bonds(1))
	add_child(bond_timer)
	bond_timer.start() 

	add_war_bonds.call_deferred(8000)

func add_war_bonds(amount: int) -> void:
	if amount <= 0: return 
	war_bonds += amount

func spend_war_bonds(amount: int) -> bool:
	if amount <= 0: return false
	if war_bonds >= amount:
		war_bonds -= amount
		return true
	return false
```

## File: Scripts/vehicle_physics.gd
```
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
var _left_pt: Vector2 = Vector2(-32.0, 0.0)
var _right_pt: Vector2 = Vector2(32.0, 0.0)
var _setup_sprite_scale: Vector2 = Vector2.ONE

# --- REALISM & TUNING PARAMETERS ---
@export_group("Weight & Rotation")
@export var gravity_scale: float = 0.72            # Slightly heavier fall/cresting response
@export var tank_inertia_factor: float = 5.0       # Lower = more responsive pitch/CoM tilt; higher = heavier
@export var tank_max_angular_speed: float = 0.75   # Allows real nose-dipping over ridges/craters
@export var max_pitch_angle: float = 0.78          # ~45 deg hard chassis limit
@export var com_belly_ratio: float = 0.62          # 0.5 = center, >0.5 = lower belly (more tippy over crests)

@export_group("Traction, Skidding & Stall")
@export var drive_traction_mu: float = 0.85
@export var brake_traction_mu: float = 1.05
@export var skid_traction_mu: float = 0.28
@export var stall_angle: float = 0.62
@export var stall_recover_angle: float = 0.42
@export var stall_overload_delay: float = 0.30
@export var stall_restart_cooldown: float = 1.60

@export_group("Hull Contact")
@export var pitch_projection_gain: float = 0.35    # Gentle CoM-aware pitch correction inside substeps
@export var max_failsafe_step_rot: float = 0.04    # Caps emergency un-clipping rotation per frame
@export var hard_clip_margin: float = 2.0          # Only triggers emergency floor past this depth (px * scale)

const SUBSTEPS: int = 2
const VELOCITY_ITERS: int = 8
const POSITION_ITERS: int = 4
const EDGE_SAMPLE_STEP: float = 5.0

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

	var track_node = _find_track_shape(unit)
	if track_node and track_node is CollisionPolygon2D:
		var poly = track_node.polygon

		if "is_enemy" in unit and unit.is_enemy:
			var flipped_poly = PackedVector2Array()
			for pt in poly:
				flipped_poly.append(Vector2(-pt.x, pt.y))
			track_node.polygon = flipped_poly
			poly = flipped_poly

		var local_poly: PackedVector2Array = []
		var min_x = 99999.0; var max_x = -99999.0
		var min_y = 99999.0; var max_y = -99999.0

		for pt in poly:
			var local_pt = unit.to_local(track_node.to_global(pt))
			if sprite and track_node.get_parent() == sprite:
				local_pt = Vector2(local_pt.x / _setup_sprite_scale.x, local_pt.y / _setup_sprite_scale.y)
			local_poly.append(local_pt)
			if local_pt.x < min_x: min_x = local_pt.x
			if local_pt.x > max_x: max_x = local_pt.x
			if local_pt.y < min_y: min_y = local_pt.y
			if local_pt.y > max_y: max_y = local_pt.y

		com_offset = Vector2((min_x + max_x) * 0.5, lerpf(min_y, max_y, com_belly_ratio))
		track_half_length = maxf((max_x - min_x) * 0.5, 10.0)

		cached_track_points.clear()
		var track_ceiling_y = lerpf(min_y, max_y, 0.22)

		for j in range(local_poly.size()):
			var p1 = local_poly[j]
			var p2 = local_poly[(j + 1) % local_poly.size()]

			if p1.y < track_ceiling_y and p2.y < track_ceiling_y:
				continue

			var seg_len = p1.distance_to(p2)
			var steps = maxi(1, ceili(seg_len / EDGE_SAMPLE_STEP))
			for s in range(steps + 1):
				var candidate = p1.lerp(p2, float(s) / float(steps))
				if candidate.y < track_ceiling_y:
					continue

				var dup = false
				for existing in cached_track_points:
					if existing.distance_squared_to(candidate) < 6.25:
						dup = true
						break
				if not dup:
					cached_track_points.append(candidate)

		if not cached_track_points.is_empty():
			_left_pt = cached_track_points[0]
			_right_pt = cached_track_points[0]
			for pt in cached_track_points:
				if pt.x < _left_pt.x: _left_pt = pt
				if pt.x > _right_pt.x: _right_pt = pt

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
	if not ground_node or not unit.data or cached_track_points.is_empty(): return

	delta = minf(delta, 0.05)
	var sub_dt: float = delta / float(SUBSTEPS)

	var is_tank: bool = (unit.unit_type == unit.UnitType.TANK) if "unit_type" in unit else true
	var target_scale: float = maxf(unit.target_scale, 0.1)
	var move_dir: float = unit.move_dir
	var rot: float = sprite.rotation

	var gx_origin: float = ground_node.global_position.x
	var gy_origin: float = ground_node.global_position.y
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

		var contacts: Array[Dictionary] = []
		for pt in cached_track_points:
			var r_world: Vector2 = ((pt - com_offset) * target_scale).rotated(rot)
			var p_world: Vector2 = com_world + r_world

			var dirt_y: float = gy_origin + ground_node.get_exact_height(p_world.x - gx_origin)
			var pen_y: float = p_world.y - dirt_y
			if pen_y > 0.0:
				var h_l: float = gy_origin + ground_node.get_exact_height(p_world.x - slope_eps - gx_origin)
				var h_r: float = gy_origin + ground_node.get_exact_height(p_world.x + slope_eps - gx_origin)
				var normal: Vector2 = Vector2(h_r - h_l, -2.0 * slope_eps).normalized()
				var tangent: Vector2 = Vector2(-normal.y, normal.x)
				var pen_n: float = pen_y * maxf(-normal.y, 0.25)

				contacts.append({
					"pt": pt,
					"r": r_world,
					"n": normal,
					"t": tangent,
					"pen_n": pen_n,
					"jn": 0.0,
					"jt": 0.0
				})

		if not contacts.is_empty():
			any_contact = true
			var num_contacts: float = float(contacts.size())
			var max_engine_impulse: float = (unit.data.move_speed * 6.5 * sub_dt) if active_drive else 999999.0

			# 2A. Sequential Impulse Velocity Solver
			for _iter in range(VELOCITY_ITERS):
				for c in contacts:
					var r: Vector2 = c["r"]
					var n: Vector2 = c["n"]
					var t: Vector2 = c["t"]

					var vp: Vector2 = Vector2(
						velocity_x - angular_velocity * r.y,
						vertical_velocity + angular_velocity * r.x
					)

					var vn: float = vp.dot(n)
					var rn_cross: float = r.x * n.y - r.y * n.x
					var k_eff_n: float = 1.0 + (rn_cross * rn_cross) / inertia_sq

					var delta_jn: float = -vn / k_eff_n
					var old_jn: float = c["jn"]
					var new_jn: float = maxf(0.0, old_jn + delta_jn)
					delta_jn = new_jn - old_jn
					c["jn"] = new_jn

					var imp_n: Vector2 = n * delta_jn
					velocity_x += imp_n.x
					vertical_velocity += imp_n.y
					angular_velocity += (r.x * imp_n.y - r.y * imp_n.x) / inertia_sq

					vp = Vector2(
						velocity_x - angular_velocity * r.y,
						vertical_velocity + angular_velocity * r.x
					)

					var vt: float = vp.dot(t)
					var rt_cross: float = r.x * t.y - r.y * t.x
					var k_eff_t: float = 1.0 + (rt_cross * rt_cross) / inertia_sq

					var delta_jt: float = (desired_hull_speed - vt) / k_eff_t
					var max_fric: float = mu * c["jn"]

					if active_drive and (delta_jt * move_dir > 0.0):
						max_fric = minf(max_fric, max_engine_impulse / num_contacts)

					var old_jt: float = c["jt"]
					var new_jt: float = clampf(old_jt + delta_jt, -max_fric, max_fric)
					delta_jt = new_jt - old_jt
					c["jt"] = new_jt

					var imp_t: Vector2 = t * delta_jt
					velocity_x += imp_t.x
					vertical_velocity += imp_t.y
					angular_velocity += (r.x * imp_t.y - r.y * imp_t.x) / inertia_sq

			for c in contacts:
				var r: Vector2 = c["r"]
				var t: Vector2 = c["t"]
				var vp: Vector2 = Vector2(velocity_x - angular_velocity * r.y, vertical_velocity + angular_velocity * r.x)
				var slip: float = absf(vp.dot(t) - desired_hull_speed)
				if slip > 12.0 and (absf(c["jt"]) >= mu * c["jn"] * 0.95 or is_stalled):
					any_skidding = true
					break

			angular_velocity *= exp(-2.2 * sub_dt)
		else:
			# Airborne: CoM-driven pitch momentum + slight nose-down bias
			var natural_fall: float = 0.30 * move_dir
			var air_diff: float = wrapf(natural_fall - rot, -PI, PI)
			angular_velocity += air_diff * 1.4 * sub_dt
			angular_velocity *= exp(-0.6 * sub_dt)

		angular_velocity = clampf(angular_velocity, -max_w, max_w)

		com_world.x += velocity_x * sub_dt
		com_world.y += vertical_velocity * sub_dt
		rot = clampf(rot + angular_velocity * sub_dt, -max_pitch, max_pitch)

		# 2B. Split-Impulse Position Solver (gentle, preserves weight & tilt)
		if not contacts.is_empty():
			for _p_iter in range(POSITION_ITERS):
				var left_pen: float = 0.0
				var right_pen: float = 0.0
				var has_left: bool = false
				var has_right: bool = false

				for c in contacts:
					var pt: Vector2 = c["pt"]
					var r_world: Vector2 = ((pt - com_offset) * target_scale).rotated(rot)
					var p_world: Vector2 = com_world + r_world

					var dirt_y: float = gy_origin + ground_node.get_exact_height(p_world.x - gx_origin)
					var pen_y: float = p_world.y - dirt_y
					if pen_y <= tread_slop:
						continue

					var n: Vector2 = c["n"]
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
			var dirt_y: float = gy_origin + ground_node.get_exact_height(p_world.x - gx_origin)
			var pen: float = p_world.y - dirt_y
			if pen > crush_thresh:
				ground_node.crush_dirt(p_world.x, minf((pen - crush_thresh) * 0.5, 4.0) * delta)

	# 3. Emergency Anti-Clip Only (leaves normal CoM tilt & suspension intact)
	var hard_limit: float = hard_clip_margin * target_scale
	for _pass in range(2):
		var max_pen: float = 0.0
		var worst_left_pen: float = 0.0
		var worst_right_pen: float = 0.0

		for pt in cached_track_points:
			var r_world: Vector2 = ((pt - com_offset) * target_scale).rotated(rot)
			var p_world: Vector2 = com_world + r_world
			var dirt_y: float = gy_origin + ground_node.get_exact_height(p_world.x - gx_origin)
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
		var dirt_y: float = gy_origin + ground_node.get_exact_height(p_world.x - gx_origin)
		var pen: float = p_world.y - dirt_y
		if pen > final_deepest: final_deepest = pen

	current_speed = velocity_x * move_dir
	unit.velocity = Vector2(velocity_x, vertical_velocity)
	current_mud_sink_ratio = clampf(final_deepest / (8.0 * target_scale), 0.0, 1.0)
```

## File: Units/british_heavytank_base.tres
```
[gd_resource type="Resource" script_class="UnitData" format=3 uid="uid://dodwi82mr4twc"]

[ext_resource type="Script" uid="uid://b87yc5bakb8f2" path="res://Scripts/unit_data.gd" id="1_f5rnm"]
[ext_resource type="PackedScene" uid="uid://bfx6456gepaec" path="res://Units/unit_mark1_tank.tscn" id="1_lra46"]
[ext_resource type="Script" uid="uid://bdu86v8s5pi4l" path="res://Scripts/weapon_data.gd" id="3_dwhrw"]

[resource]
script = ExtResource("1_f5rnm")
scene = ExtResource("1_lra46")
cost = 250
spawn_facility = 1
max_hp = 400.0
armor_thickness_mm = 10.0
walk_out_distance = 150.0
is_vehicle = true
engine_power = 250.0
metadata/_custom_type_script = "uid://b87yc5bakb8f2"
```

## File: Units/unit_field_artillery.tscn
```
[gd_scene format=3 uid="uid://c2ovm003k25k0"]

[ext_resource type="Texture2D" uid="uid://bsdj5hhcvfyk5" path="res://Units/unit_field_artillery.png" id="1_6mnbk"]

[sub_resource type="RectangleShape2D" id="RectangleShape2D_pwc6b"]
size = Vector2(676, 508)

[node name="FieldArtillery" type="CharacterBody2D" unique_id=1767814278]

[node name="Sprite2D" type="Sprite2D" parent="." unique_id=1029760055]
scale = Vector2(0.25, 0.25)
texture = ExtResource("1_6mnbk")
offset = Vector2(0, -512)

[node name="CollisionShape2D" type="CollisionShape2D" parent="." unique_id=1666978023]
position = Vector2(-2.5, -63.5)
scale = Vector2(0.25, 0.25)
shape = SubResource("RectangleShape2D_pwc6b")
```

## File: Scenes/british_barracks.tscn
```
[gd_scene format=3 uid="uid://bucr1vu21msgf"]

[ext_resource type="Texture2D" uid="uid://cafsxh37516m" path="res://Assets/barracks_british.png" id="1_h6s86"]

[node name="Barracks" type="Sprite2D" unique_id=2036913953]
z_as_relative = false
scale = Vector2(0.5, 0.5)
texture = ExtResource("1_h6s86")

[node name="InfantryMarker" type="Marker2D" parent="." unique_id=1781454727]
position = Vector2(-40, 612)
```

## File: Scenes/lanes.tscn
```
[gd_scene format=3 uid="uid://b6cm8nqyp6odk"]

[ext_resource type="Texture2D" uid="uid://cts2xi7m5hg86" path="res://Assets/toplane_mud.png" id="1_ofoup"]
[ext_resource type="Script" uid="uid://b7cenmnoqif7y" path="res://Scripts/destructible_ground.gd" id="2_xhucn"]
[ext_resource type="Texture2D" uid="uid://chlt27iap4c36" path="res://Assets/middlelane_mud.png" id="3_0o2pu"]
[ext_resource type="Texture2D" uid="uid://cmd02fjl27hy8" path="res://Assets/bottomlane_mud.png" id="4_k0gw0"]

[node name="Lanes" type="Node2D" unique_id=504141385]
y_sort_enabled = true

[node name="TopLane" type="Node2D" parent="." unique_id=1733376067]
y_sort_enabled = true
position = Vector2(0, 400)

[node name="DestructibleGround" type="Polygon2D" parent="TopLane" unique_id=1914918220]
z_index = -5
texture_repeat = 2
color = Color(1, 1, 1, 0)
texture = ExtResource("1_ofoup")
polygon = PackedVector2Array(0, 0, 20, 0, 40, 0, 60, 0, 80, 0, 100, 0, 120, 0, 140, 0, 160, 0, 180, 0, 200, 0, 220, 0, 240, 0, 260, 0, 280, 0, 300, 0, 320, 0, 340, 0, 360, 0, 380, 0, 400, 0, 420, 0, 440, 0, 460, 0, 480, 0, 500, 0, 520, 0, 540, 0, 560, 0, 580, 0, 600, 0, 620, 0, 640, 0, 660, 0, 680, 0, 700, 0, 720, 0, 740, 0, 760, 0, 780, 0, 800, 0, 820, 0, 840, 0, 860, 0, 880, 0, 900, 0, 920, 0, 940, 0, 960, 0, 980, 0, 1000, 0, 1020, 0, 1040, 0, 1060, 0, 1080, 0, 1100, 0, 1120, 0, 1140, 0, 1160, 0, 1180, 0, 1200, 0, 1220, 0, 1240, 0, 1260, 0, 1280, 0, 1300, 0, 1320, 0, 1340, 0, 1360, 0, 1380, 0, 1400, 0, 1420, 0, 1440, 0, 1460, 0, 1480, 0, 1500, 0, 1520, 0, 1540, 0, 1560, 0, 1580, 0, 1600, 0, 1620, 0, 1640, 0, 1660, 0, 1680, 0, 1700, 0, 1720, 0, 1740, 0, 1760, 0, 1780, 0, 1800, 0, 1820, 0, 1840, 0, 1860, 0, 1880, 0, 1900, 0, 1920, 0, 1940, 0, 1960, 0, 1980, 0, 2000, 0, 2020, 0, 2040, 0, 2060, 0, 2080, 0, 2100, 0, 2120, 0, 2140, 0, 2160, 0, 2180, 0, 2200, 0, 2220, 0, 2240, 0, 2260, 0, 2280, 0, 2300, 0, 2320, 0, 2340, 0, 2360, 0, 2380, 0, 2400, 0, 2420, 0, 2440, 0, 2460, 0, 2480, 0, 2500, 0, 2520, 0, 2540, 0, 2560, 0, 2580, 0, 2600, 0, 2620, 0, 2640, 0, 2660, 0, 2680, 0, 2700, 0, 2720, 0, 2740, 0, 2760, 0, 2780, 0, 2800, 0, 2820, 0, 2840, 0, 2860, 0, 2880, 0, 2900, 0, 2920, 0, 2940, 0, 2960, 0, 2980, 0, 3000, 0, 3020, 0, 3040, 0, 3060, 0, 3080, 0, 3100, 0, 3120, 0, 3140, 0, 3160, 0, 3180, 0, 3200, 0, 3220, 0, 3240, 0, 3260, 0, 3280, 0, 3300, 0, 3320, 0, 3340, 0, 3360, 0, 3380, 0, 3400, 0, 3420, 0, 3440, 0, 3460, 0, 3480, 0, 3500, 0, 3520, 0, 3540, 0, 3560, 0, 3580, 0, 3600, 0, 3620, 0, 3640, 0, 3660, 0, 3680, 0, 3700, 0, 3720, 0, 3740, 0, 3760, 0, 3780, 0, 3800, 0, 3820, 0, 3840, 0, 3860, 0, 3880, 0, 3900, 0, 3920, 0, 3940, 0, 3960, 0, 3980, 0, 4000, 0, 4020, 0, 4040, 0, 4060, 0, 4080, 0, 4100, 0, 4120, 0, 4140, 0, 4160, 0, 4180, 0, 4200, 0, 4220, 0, 4240, 0, 4260, 0, 4280, 0, 4300, 0, 4320, 0, 4340, 0, 4360, 0, 4380, 0, 4400, 0, 4420, 0, 4440, 0, 4460, 0, 4480, 0, 4500, 0, 4520, 0, 4540, 0, 4560, 0, 4580, 0, 4600, 0, 4620, 0, 4640, 0, 4660, 0, 4680, 0, 4700, 0, 4720, 0, 4740, 0, 4760, 0, 4780, 0, 4800, 0, 4820, 0, 4840, 0, 4860, 0, 4880, 0, 4900, 0, 4920, 0, 4940, 0, 4960, 0, 4980, 0, 5000, 0, 5020, 0, 5040, 0, 5060, 0, 5080, 0, 5100, 0, 5120, 0, 5140, 0, 5160, 0, 5180, 0, 5200, 0, 5220, 0, 5240, 0, 5260, 0, 5280, 0, 5300, 0, 5320, 0, 5340, 0, 5360, 0, 5380, 0, 5400, 0, 5420, 0, 5440, 0, 5460, 0, 5480, 0, 5500, 0, 5520, 0, 5540, 0, 5560, 0, 5580, 0, 5600, 0, 5620, 0, 5640, 0, 5660, 0, 5680, 0, 5700, 0, 5720, 0, 5740, 0, 5760, 0, 5780, 0, 5800, 0, 5820, 0, 5840, 0, 5860, 0, 5880, 0, 5900, 0, 5920, 0, 5940, 0, 5960, 0, 5980, 0, 6000, 0, 6020, 0, 6040, 0, 6060, 0, 6080, 0, 6100, 0, 6120, 0, 6140, 0, 6160, 0, 6180, 0, 6200, 0, 6220, 0, 6240, 0, 6260, 0, 6280, 0, 6300, 0, 6320, 0, 6340, 0, 6360, 0, 6380, 0, 6400, 0, 6420, 0, 6440, 0, 6460, 0, 6480, 0, 6500, 0, 6520, 0, 6540, 0, 6560, 0, 6580, 0, 6600, 0, 6620, 0, 6640, 0, 6660, 0, 6680, 0, 6700, 0, 6720, 0, 6740, 0, 6760, 0, 6780, 0, 6800, 0, 6820, 0, 6840, 0, 6860, 0, 6880, 0, 6900, 0, 6920, 0, 6940, 0, 6960, 0, 6980, 0, 7000, 0, 7020, 0, 7040, 0, 7060, 0, 7080, 0, 7100, 0, 7120, 0, 7140, 0, 7160, 0, 7180, 0, 7200, 0, 7220, 0, 7240, 0, 7260, 0, 7280, 0, 7300, 0, 7320, 0, 7340, 0, 7360, 0, 7380, 0, 7400, 0, 7420, 0, 7440, 0, 7460, 0, 7480, 0, 7500, 0, 7520, 0, 7540, 0, 7560, 0, 7580, 0, 7600, 0, 7620, 0, 7640, 0, 7660, 0, 7680, 0, 7700, 0, 7720, 0, 7740, 0, 7760, 0, 7780, 0, 7800, 0, 7820, 0, 7840, 0, 7860, 0, 7880, 0, 7900, 0, 7920, 0, 7940, 0, 7960, 0, 7980, 0, 8000, 0, 8020, 0, 8040, 0, 8060, 0, 8080, 0, 8100, 0, 8120, 0, 8140, 0, 8160, 0, 8180, 0, 8200, 0, 8220, 0, 8240, 0, 8260, 0, 8280, 0, 8300, 0, 8320, 0, 8340, 0, 8360, 0, 8380, 0, 8400, 0, 8420, 0, 8440, 0, 8460, 0, 8480, 0, 8500, 0, 8520, 0, 8540, 0, 8560, 0, 8580, 0, 8600, 0, 8620, 0, 8640, 0, 8660, 0, 8680, 0, 8700, 0, 8720, 0, 8740, 0, 8760, 0, 8780, 0, 8800, 0, 8820, 0, 8840, 0, 8860, 0, 8880, 0, 8900, 0, 8920, 0, 8940, 0, 8960, 0, 8980, 0, 9000, 0, 9020, 0, 9040, 0, 9060, 0, 9080, 0, 9100, 0, 9120, 0, 9140, 0, 9160, 0, 9180, 0, 9200, 0, 9220, 0, 9240, 0, 9260, 0, 9280, 0, 9300, 0, 9320, 0, 9340, 0, 9360, 0, 9380, 0, 9400, 0, 9420, 0, 9440, 0, 9460, 0, 9480, 0, 9500, 0, 9520, 0, 9540, 0, 9560, 0, 9580, 0, 9600, 0, 9620, 0, 9640, 0, 9660, 0, 9680, 0, 9700, 0, 9720, 0, 9740, 0, 9760, 0, 9780, 0, 9800, 0, 9820, 0, 9840, 0, 9860, 0, 9880, 0, 9900, 0, 9920, 0, 9940, 0, 9960, 0, 9980, 0, 10000, 0, 10020, 0, 10040, 0, 10060, 0, 10080, 0, 10100, 0, 10120, 0, 10140, 0, 10160, 0, 10180, 0, 10200, 0, 10220, 0, 10240, 0, 10260, 0, 10280, 0, 10300, 0, 10320, 0, 10340, 0, 10360, 0, 10380, 0, 10400, 0, 10420, 0, 10440, 0, 10460, 0, 10480, 0, 10500, 0, 10520, 0, 10540, 0, 10560, 0, 10580, 0, 10600, 0, 10620, 0, 10640, 0, 10660, 0, 10680, 0, 10700, 0, 10720, 0, 10740, 0, 10760, 0, 10780, 0, 10800, 0, 10820, 0, 10840, 0, 10860, 0, 10880, 0, 10900, 0, 10920, 0, 10940, 0, 10960, 0, 10980, 0, 11000, 0, 11020, 0, 11040, 0, 11060, 0, 11080, 0, 11100, 0, 11120, 0, 11140, 0, 11160, 0, 11180, 0, 11200, 0, 11220, 0, 11240, 0, 11260, 0, 11280, 0, 11300, 0, 11320, 0, 11340, 0, 11360, 0, 11380, 0, 11400, 0, 11420, 0, 11440, 0, 11460, 0, 11480, 0, 11500, 0, 11520, 0, 11540, 0, 11560, 0, 11580, 0, 11600, 0, 11620, 0, 11640, 0, 11660, 0, 11680, 0, 11700, 0, 11720, 0, 11740, 0, 11760, 0, 11780, 0, 11800, 0, 11820, 0, 11840, 0, 11860, 0, 11880, 0, 11900, 0, 11920, 0, 11940, 0, 11960, 0, 11980, 0, 12000, 0, 12020, 0, 12040, 0, 12060, 0, 12080, 0, 12100, 0, 12120, 0, 12140, 0, 12160, 0, 12180, 0, 12200, 0, 12220, 0, 12240, 0, 12260, 0, 12280, 0, 12300, 0, 12320, 0, 12340, 0, 12360, 0, 12380, 0, 12400, 0, 12420, 0, 12440, 0, 12460, 0, 12480, 0, 12500, 0, 12520, 0, 12540, 0, 12560, 0, 12580, 0, 12600, 0, 12620, 0, 12640, 0, 12660, 0, 12680, 0, 12700, 0, 12720, 0, 12740, 0, 12760, 0, 12780, 0, 12800, 0, 12820, 0, 12840, 0, 12860, 0, 12880, 0, 12900, 0, 12920, 0, 12940, 0, 12960, 0, 12980, 0, 13000, 0, 13020, 0, 13040, 0, 13060, 0, 13080, 0, 13100, 0, 13120, 0, 13140, 0, 13160, 0, 13180, 0, 13200, 0, 13220, 0, 13240, 0, 13260, 0, 13280, 0, 13300, 0, 13320, 0, 13340, 0, 13360, 0, 13380, 0, 13400, 0, 13420, 0, 13440, 0, 13460, 0, 13480, 0, 13500, 0, 13520, 0, 13540, 0, 13560, 0, 13580, 0, 13600, 0, 13620, 0, 13640, 0, 13660, 0, 13680, 0, 13700, 0, 13720, 0, 13740, 0, 13760, 0, 13780, 0, 13800, 0, 13820, 0, 13840, 0, 13860, 0, 13880, 0, 13900, 0, 13920, 0, 13940, 0, 13960, 0, 13980, 0, 14000, 0, 14020, 0, 14040, 0, 14060, 0, 14080, 0, 14100, 0, 14120, 0, 14140, 0, 14160, 0, 14180, 0, 14200, 0, 14220, 0, 14240, 0, 14260, 0, 14280, 0, 14300, 0, 14320, 0, 14340, 0, 14360, 0, 14380, 0, 14400, 0, 14420, 0, 14440, 0, 14460, 0, 14480, 0, 14500, 0, 14520, 0, 14540, 0, 14560, 0, 14580, 0, 14600, 0, 14620, 0, 14640, 0, 14660, 0, 14680, 0, 14700, 0, 14720, 0, 14740, 0, 14760, 0, 14780, 0, 14800, 0, 14820, 0, 14840, 0, 14860, 0, 14880, 0, 14900, 0, 14920, 0, 14940, 0, 14960, 0, 14980, 0, 15000, 0, 15020, 0, 15040, 0, 15060, 0, 15080, 0, 15100, 0, 15120, 0, 15140, 0, 15160, 0, 15180, 0, 15200, 0, 15220, 0, 15240, 0, 15260, 0, 15280, 0, 15300, 0, 15320, 0, 15340, 0, 15360, 0, 15380, 0, 15400, 0, 15420, 0, 15440, 0, 15460, 0, 15480, 0, 15500, 0, 15520, 0, 15540, 0, 15560, 0, 15580, 0, 15600, 0, 15620, 0, 15640, 0, 15660, 0, 15680, 0, 15700, 0, 15720, 0, 15740, 0, 15760, 0, 15780, 0, 15800, 0, 15820, 0, 15840, 0, 15860, 0, 15880, 0, 15900, 0, 15920, 0, 15940, 0, 15960, 0, 15980, 0, 16000, 0, 16020, 0, 16040, 0, 16060, 0, 16080, 0, 16100, 0, 16120, 0, 16140, 0, 16160, 0, 16180, 0, 16200, 0, 16220, 0, 16240, 0, 16260, 0, 16280, 0, 16300, 0, 16320, 0, 16340, 0, 16360, 0, 16380, 0, 16400, 0, 16420, 0, 16440, 0, 16460, 0, 16480, 0, 16500, 0, 16520, 0, 16540, 0, 16560, 0, 16580, 0, 16600, 0, 16620, 0, 16640, 0, 16660, 0, 16680, 0, 16700, 0, 16720, 0, 16740, 0, 16760, 0, 16780, 0, 16800, 0, 16820, 0, 16840, 0, 16860, 0, 16880, 0, 16900, 0, 16920, 0, 16940, 0, 16960, 0, 16980, 0, 17000, 0, 17020, 0, 17040, 0, 17060, 0, 17080, 0, 17100, 0, 17120, 0, 17140, 0, 17160, 0, 17180, 0, 17200, 0, 17220, 0, 17240, 0, 17260, 0, 17280, 0, 17300, 0, 17320, 0, 17340, 0, 17360, 0, 17380, 0, 17400, 0, 17420, 0, 17440, 0, 17460, 0, 17480, 0, 17500, 0, 17520, 0, 17540, 0, 17560, 0, 17580, 0, 17600, 0, 17620, 0, 17640, 0, 17660, 0, 17680, 0, 17700, 0, 17720, 0, 17740, 0, 17760, 0, 17780, 0, 17800, 0, 17820, 0, 17840, 0, 17860, 0, 17880, 0, 17900, 0, 17920, 0, 17940, 0, 17960, 0, 17980, 0, 18000, 0, 18020, 0, 18040, 0, 18060, 0, 18080, 0, 18100, 0, 18120, 0, 18140, 0, 18160, 0, 18180, 0, 18200, 0, 18220, 0, 18240, 0, 18260, 0, 18280, 0, 18300, 0, 18320, 0, 18340, 0, 18360, 0, 18380, 0, 18400, 0, 18420, 0, 18440, 0, 18460, 0, 18480, 0, 18500, 0, 18520, 0, 18540, 0, 18560, 0, 18580, 0, 18600, 0, 18620, 0, 18640, 0, 18660, 0, 18680, 0, 18700, 0, 18720, 0, 18740, 0, 18760, 0, 18780, 0, 18800, 0, 18820, 0, 18840, 0, 18860, 0, 18880, 0, 18900, 0, 18920, 0, 18940, 0, 18960, 0, 18980, 0, 19000, 0, 19020, 0, 19040, 0, 19060, 0, 19080, 0, 19100, 0, 19120, 0, 19140, 0, 19160, 0, 19180, 0, 19200, 0, 19220, 0, 19240, 0, 19260, 0, 19280, 0, 19300, 0, 19320, 0, 19340, 0, 19360, 0, 19380, 0, 19400, 0, 19420, 0, 19440, 0, 19460, 0, 19480, 0, 19500, 0, 19520, 0, 19540, 0, 19560, 0, 19580, 0, 19600, 0, 19620, 0, 19640, 0, 19660, 0, 19680, 0, 19700, 0, 19720, 0, 19740, 0, 19760, 0, 19780, 0, 19800, 0, 19820, 0, 19840, 0, 19860, 0, 19880, 0, 19900, 0, 19920, 0, 19940, 0, 19960, 0, 19980, 0, 20000, 0, 20020, 0, 20040, 0, 20060, 0, 20080, 0, 20100, 0, 20120, 0, 20140, 0, 20160, 0, 20180, 0, 20200, 0, 20220, 0, 20240, 0, 20260, 0, 20280, 0, 20300, 0, 20320, 0, 20340, 0, 20360, 0, 20380, 0, 20400, 0, 20420, 0, 20440, 0, 20460, 0, 20480, 0, 20500, 0, 20520, 0, 20540, 0, 20560, 0, 20580, 0, 20600, 0, 20620, 0, 20640, 0, 20660, 0, 20680, 0, 20700, 0, 20720, 0, 20740, 0, 20760, 0, 20780, 0, 20800, 0, 20820, 0, 20840, 0, 20860, 0, 20880, 0, 20900, 0, 20920, 0, 20940, 0, 20960, 0, 20980, 0, 21000, 0, 21020, 0, 21040, 0, 21060, 0, 21080, 0, 21100, 0, 21120, 0, 21140, 0, 21160, 0, 21180, 0, 21200, 0, 21220, 0, 21240, 0, 21260, 0, 21280, 0, 21300, 0, 21320, 0, 21340, 0, 21360, 0, 21380, 0, 21400, 0, 21420, 0, 21440, 0, 21460, 0, 21480, 0, 21500, 0, 21520, 0, 21540, 0, 21560, 0, 21580, 0, 21600, 0, 21620, 0, 21640, 0, 21660, 0, 21680, 0, 21700, 0, 21720, 0, 21740, 0, 21760, 0, 21780, 0, 21800, 0, 21820, 0, 21840, 0, 21860, 0, 21880, 0, 21900, 0, 21920, 0, 21940, 0, 21960, 0, 21980, 0, 22000, 0, 22020, 0, 22040, 0, 22060, 0, 22080, 0, 22100, 0, 22120, 0, 22140, 0, 22160, 0, 22180, 0, 22200, 0, 22220, 0, 22240, 0, 22260, 0, 22280, 0, 22300, 0, 22320, 0, 22340, 0, 22360, 0, 22380, 0, 22400, 0, 22420, 0, 22440, 0, 22460, 0, 22480, 0, 22500, 0, 22520, 0, 22540, 0, 22560, 0, 22580, 0, 22600, 0, 22620, 0, 22640, 0, 22660, 0, 22680, 0, 22700, 0, 22720, 0, 22740, 0, 22760, 0, 22780, 0, 22800, 0, 22820, 0, 22840, 0, 22860, 0, 22880, 0, 22900, 0, 22920, 0, 22940, 0, 22960, 0, 22980, 0, 23000, 0, 23020, 0, 23040, 0, 23060, 0, 23080, 0, 23100, 0, 23120, 0, 23140, 0, 23160, 0, 23180, 0, 23200, 0, 23220, 0, 23240, 0, 23260, 0, 23280, 0, 23300, 0, 23320, 0, 23340, 0, 23360, 0, 23380, 0, 23400, 0, 23420, 0, 23440, 0, 23460, 0, 23480, 0, 23500, 0, 23520, 0, 23540, 0, 23560, 0, 23580, 0, 23600, 0, 23620, 0, 23640, 0, 23660, 0, 23680, 0, 23700, 0, 23720, 0, 23740, 0, 23760, 0, 23780, 0, 23800, 0, 23820, 0, 23840, 0, 23860, 0, 23880, 0, 23900, 0, 23920, 0, 23940, 0, 23960, 0, 23980, 0, 24000, 0, 24020, 0, 24040, 0, 24060, 0, 24080, 0, 24100, 0, 24120, 0, 24140, 0, 24160, 0, 24180, 0, 24200, 0, 24220, 0, 24240, 0, 24260, 0, 24280, 0, 24300, 0, 24320, 0, 24340, 0, 24360, 0, 24380, 0, 24400, 0, 24420, 0, 24440, 0, 24460, 0, 24480, 0, 24500, 0, 24520, 0, 24540, 0, 24560, 0, 24580, 0, 24600, 0, 24620, 0, 24640, 0, 24660, 0, 24680, 0, 24700, 0, 24720, 0, 24740, 0, 24760, 0, 24780, 0, 24800, 0, 24820, 0, 24840, 0, 24860, 0, 24880, 0, 24900, 0, 24920, 0, 24940, 0, 24960, 0, 24980, 0, 25000, 0, 25020, 0, 25040, 0, 25060, 0, 25080, 0, 25100, 0, 25120, 0, 25140, 0, 25160, 0, 25180, 0, 25200, 0, 25220, 0, 25240, 0, 25260, 0, 25280, 0, 25300, 0, 25320, 0, 25340, 0, 25360, 0, 25380, 0, 25400, 0, 25420, 0, 25440, 0, 25460, 0, 25480, 0, 25500, 0, 25520, 0, 25540, 0, 25560, 0, 25580, 0, 25600, 0, 25620, 0, 25640, 0, 25660, 0, 25680, 0, 25700, 0, 25720, 0, 25740, 0, 25760, 0, 25780, 0, 25800, 0, 25820, 0, 25840, 0, 25860, 0, 25880, 0, 25900, 0, 25920, 0, 25940, 0, 25960, 0, 25980, 0, 26000, 0, 26020, 0, 26040, 0, 26060, 0, 26080, 0, 26100, 0, 26120, 0, 26140, 0, 26160, 0, 26180, 0, 26200, 0, 26220, 0, 26240, 0, 26260, 0, 26280, 0, 26300, 0, 26320, 0, 26340, 0, 26360, 0, 26380, 0, 26400, 0, 26420, 0, 26440, 0, 26460, 0, 26480, 0, 26500, 0, 26520, 0, 26540, 0, 26560, 0, 26580, 0, 26600, 0, 26620, 0, 26640, 0, 26660, 0, 26680, 0, 26700, 0, 26720, 0, 26740, 0, 26760, 0, 26780, 0, 26800, 0, 26820, 0, 26840, 0, 26860, 0, 26880, 0, 26900, 0, 26920, 0, 26940, 0, 26960, 0, 26980, 0, 27000, 0, 27020, 0, 27040, 0, 27060, 0, 27080, 0, 27100, 0, 27120, 0, 27140, 0, 27160, 0, 27180, 0, 27200, 0, 27220, 0, 27240, 0, 27260, 0, 27280, 0, 27300, 0, 27320, 0, 27340, 0, 27360, 0, 27380, 0, 27400, 0, 27420, 0, 27440, 0, 27460, 0, 27480, 0, 27500, 0, 27520, 0, 27540, 0, 27560, 0, 27580, 0, 27600, 0, 27620, 0, 27640, 0, 27660, 0, 27680, 0, 27700, 0, 27720, 0, 27740, 0, 27760, 0, 27780, 0, 27800, 0, 27820, 0, 27840, 0, 27860, 0, 27880, 0, 27900, 0, 27920, 0, 27940, 0, 27960, 0, 27980, 0, 28000, 0, 28020, 0, 28040, 0, 28060, 0, 28080, 0, 28100, 0, 28120, 0, 28140, 0, 28160, 0, 28180, 0, 28200, 0, 28220, 0, 28240, 0, 28260, 0, 28280, 0, 28300, 0, 28320, 0, 28340, 0, 28360, 0, 28380, 0, 28400, 0, 28420, 0, 28440, 0, 28460, 0, 28480, 0, 28500, 0, 28520, 0, 28540, 0, 28560, 0, 28580, 0, 28600, 0, 28620, 0, 28640, 0, 28660, 0, 28680, 0, 28700, 0, 28720, 0, 28740, 0, 28760, 0, 28780, 0, 28800, 0, 28820, 0, 28840, 0, 28860, 0, 28880, 0, 28900, 0, 28920, 0, 28940, 0, 28960, 0, 28980, 0, 29000, 0, 29020, 0, 29040, 0, 29060, 0, 29080, 0, 29100, 0, 29120, 0, 29140, 0, 29160, 0, 29180, 0, 29200, 0, 29220, 0, 29240, 0, 29260, 0, 29280, 0, 29300, 0, 29320, 0, 29340, 0, 29360, 0, 29380, 0, 29400, 0, 29420, 0, 29440, 0, 29460, 0, 29480, 0, 29500, 0, 29520, 0, 29540, 0, 29560, 0, 29580, 0, 29600, 0, 29620, 0, 29640, 0, 29660, 0, 29680, 0, 29700, 0, 29720, 0, 29740, 0, 29760, 0, 29780, 0, 29800, 0, 29820, 0, 29840, 0, 29860, 0, 29880, 0, 29900, 0, 29920, 0, 29940, 0, 29960, 0, 29980, 0, 30000, 0, 30020, 0, 30040, 0, 30060, 0, 30080, 0, 30100, 0, 30120, 0, 30140, 0, 30160, 0, 30180, 0, 30200, 0, 30220, 0, 30240, 0, 30260, 0, 30280, 0, 30300, 0, 30320, 0, 30340, 0, 30360, 0, 30380, 0, 30400, 0, 30420, 0, 30440, 0, 30460, 0, 30480, 0, 30500, 0, 30520, 0, 30540, 0, 30560, 0, 30580, 0, 30600, 0, 30620, 0, 30640, 0, 30660, 0, 30680, 0, 30700, 0, 30720, 0, 30740, 0, 30760, 0, 30780, 0, 30800, 0, 30820, 0, 30840, 0, 30860, 0, 30880, 0, 30900, 0, 30920, 0, 30940, 0, 30960, 0, 30980, 0, 31000, 0, 31020, 0, 31040, 0, 31060, 0, 31080, 0, 31100, 0, 31120, 0, 31140, 0, 31160, 0, 31180, 0, 31200, 0, 31220, 0, 31240, 0, 31260, 0, 31280, 0, 31300, 0, 31320, 0, 31340, 0, 31360, 0, 31380, 0, 31400, 0, 31420, 0, 31440, 0, 31460, 0, 31480, 0, 31500, 0, 31520, 0, 31540, 0, 31560, 0, 31580, 0, 31600, 0, 31620, 0, 31640, 0, 31660, 0, 31680, 0, 31700, 0, 31720, 0, 31740, 0, 31760, 0, 31780, 0, 31800, 0, 31820, 0, 31840, 0, 31860, 0, 31880, 0, 31900, 0, 31920, 0, 31940, 0, 31960, 0, 31980, 0, 32000, 0, 32020, 0, 32040, 0, 32060, 0, 32080, 0, 32100, 0, 32120, 0, 32140, 0, 32160, 0, 32180, 0, 32200, 0, 32220, 0, 32240, 0, 32260, 0, 32280, 0, 32300, 0, 32320, 0, 32340, 0, 32360, 0, 32380, 0, 32400, 0, 32420, 0, 32440, 0, 32460, 0, 32480, 0, 32500, 0, 32520, 0, 32540, 0, 32560, 0, 32580, 0, 32600, 0, 32620, 0, 32640, 0, 32660, 0, 32680, 0, 32700, 0, 32720, 0, 32740, 0, 32760, 0, 32780, 0, 32800, 0, 32820, 0, 32840, 0, 32860, 0, 32880, 0, 32900, 0, 32920, 0, 32940, 0, 32960, 0, 32980, 0, 33000, 0, 33020, 0, 33040, 0, 33060, 0, 33080, 0, 33100, 0, 33120, 0, 33140, 0, 33160, 0, 33180, 0, 33200, 0, 33220, 0, 33240, 0, 33260, 0, 33280, 0, 33300, 0, 33320, 0, 33340, 0, 33360, 0, 33380, 0, 33400, 0, 33420, 0, 33440, 0, 33460, 0, 33480, 0, 33500, 0, 33520, 0, 33540, 0, 33560, 0, 33580, 0, 33600, 0, 33620, 0, 33640, 0, 33660, 0, 33680, 0, 33700, 0, 33720, 0, 33740, 0, 33760, 0, 33780, 0, 33800, 0, 33820, 0, 33840, 0, 33860, 0, 33880, 0, 33900, 0, 33920, 0, 33940, 0, 33960, 0, 33980, 0, 34000, 0, 34020, 0, 34040, 0, 34060, 0, 34080, 0, 34100, 0, 34120, 0, 34140, 0, 34160, 0, 34180, 0, 34200, 0, 34220, 0, 34240, 0, 34260, 0, 34280, 0, 34300, 0, 34320, 0, 34340, 0, 34360, 0, 34380, 0, 34400, 0, 34420, 0, 34440, 0, 34460, 0, 34480, 0, 34500, 0, 34520, 0, 34540, 0, 34560, 0, 34580, 0, 34600, 0, 34620, 0, 34640, 0, 34660, 0, 34680, 0, 34700, 0, 34720, 0, 34740, 0, 34760, 0, 34780, 0, 34800, 0, 34820, 0, 34840, 0, 34860, 0, 34880, 0, 34900, 0, 34920, 0, 34940, 0, 34960, 0, 34980, 0, 35000, 0, 35020, 0, 35040, 0, 35060, 0, 35080, 0, 35100, 0, 35120, 0, 35140, 0, 35160, 0, 35180, 0, 35200, 0, 35220, 0, 35240, 0, 35260, 0, 35280, 0, 35300, 0, 35320, 0, 35340, 0, 35360, 0, 35380, 0, 35400, 0, 35420, 0, 35440, 0, 35460, 0, 35480, 0, 35500, 0, 35520, 0, 35540, 0, 35560, 0, 35580, 0, 35600, 0, 35620, 0, 35640, 0, 35660, 0, 35680, 0, 35700, 0, 35720, 0, 35740, 0, 35760, 0, 35780, 0, 35800, 0, 35820, 0, 35840, 0, 35860, 0, 35880, 0, 35900, 0, 35920, 0, 35940, 0, 35960, 0, 35980, 0, 36000, 0, 36020, 0, 36040, 0, 36060, 0, 36080, 0, 36100, 0, 36120, 0, 36140, 0, 36160, 0, 36180, 0, 36200, 0, 36220, 0, 36240, 0, 36260, 0, 36280, 0, 36300, 0, 36320, 0, 36340, 0, 36360, 0, 36380, 0, 36400, 0, 36420, 0, 36440, 0, 36460, 0, 36480, 0, 36500, 0, 36520, 0, 36540, 0, 36560, 0, 36580, 0, 36600, 0, 36620, 0, 36640, 0, 36660, 0, 36680, 0, 36700, 0, 36720, 0, 36740, 0, 36760, 0, 36780, 0, 36800, 0, 36820, 0, 36840, 0, 36860, 0, 36880, 0, 36900, 0, 36920, 0, 36940, 0, 36960, 0, 36980, 0, 37000, 0, 37020, 0, 37040, 0, 37060, 0, 37080, 0, 37100, 0, 37120, 0, 37140, 0, 37160, 0, 37180, 0, 37200, 0, 37220, 0, 37240, 0, 37260, 0, 37280, 0, 37300, 0, 37320, 0, 37340, 0, 37360, 0, 37380, 0, 37400, 0, 37420, 0, 37440, 0, 37460, 0, 37480, 0, 37500, 0, 37520, 0, 37540, 0, 37560, 0, 37580, 0, 37600, 0, 37620, 0, 37640, 0, 37660, 0, 37680, 0, 37700, 0, 37720, 0, 37740, 0, 37760, 0, 37780, 0, 37800, 0, 37820, 0, 37840, 0, 37860, 0, 37880, 0, 37900, 0, 37920, 0, 37940, 0, 37960, 0, 37980, 0, 38000, 0, 38020, 0, 38040, 0, 38060, 0, 38080, 0, 38100, 0, 38120, 0, 38140, 0, 38160, 0, 38180, 0, 38200, 0, 38220, 0, 38240, 0, 38260, 0, 38280, 0, 38300, 0, 38320, 0, 38340, 0, 38360, 0, 38380, 0, 38400, 0, 38420, 0, 38440, 0, 38460, 0, 38480, 0, 38500, 0, 38520, 0, 38540, 0, 38560, 0, 38580, 0, 38600, 0, 38620, 0, 38640, 0, 38660, 0, 38680, 0, 38700, 0, 38720, 0, 38740, 0, 38760, 0, 38780, 0, 38800, 0, 38820, 0, 38840, 0, 38860, 0, 38880, 0, 38900, 0, 38920, 0, 38940, 0, 38960, 0, 38980, 0, 39000, 0, 39020, 0, 39040, 0, 39060, 0, 39080, 0, 39100, 0, 39120, 0, 39140, 0, 39160, 0, 39180, 0, 39200, 0, 39220, 0, 39240, 0, 39260, 0, 39280, 0, 39300, 0, 39320, 0, 39340, 0, 39360, 0, 39380, 0, 39400, 0, 39420, 0, 39440, 0, 39460, 0, 39480, 0, 39500, 0, 39520, 0, 39540, 0, 39560, 0, 39580, 0, 39600, 0, 39620, 0, 39640, 0, 39660, 0, 39680, 0, 39700, 0, 39720, 0, 39740, 0, 39760, 0, 39780, 0, 39800, 0, 39820, 0, 39840, 0, 39860, 0, 39880, 0, 39900, 0, 39920, 0, 39940, 0, 39960, 0, 39980, 0, 39999, 0, 40000, 2000, 0, 2000)
uv = PackedVector2Array(0, 0, 80, 0, 160, 0, 240, 0, 320, 0, 400, 0, 480, 0, 560, 0, 640, 0, 720, 0, 800, 0, 880, 0, 960, 0, 1040, 0, 1120, 0, 1200, 0, 1280, 0, 1360, 0, 1440, 0, 1520, 0, 1600, 0, 1680, 0, 1760, 0, 1840, 0, 1920, 0, 2000, 0, 2080, 0, 2160, 0, 2240, 0, 2320, 0, 2400, 0, 2480, 0, 2560, 0, 2640, 0, 2720, 0, 2800, 0, 2880, 0, 2960, 0, 3040, 0, 3120, 0, 3200, 0, 3280, 0, 3360, 0, 3440, 0, 3520, 0, 3600, 0, 3680, 0, 3760, 0, 3840, 0, 3920, 0, 4000, 0, 4080, 0, 4160, 0, 4240, 0, 4320, 0, 4400, 0, 4480, 0, 4560, 0, 4640, 0, 4720, 0, 4800, 0, 4880, 0, 4960, 0, 5040, 0, 5120, 0, 5200, 0, 5280, 0, 5360, 0, 5440, 0, 5520, 0, 5600, 0, 5680, 0, 5760, 0, 5840, 0, 5920, 0, 6000, 0, 6080, 0, 6160, 0, 6240, 0, 6320, 0, 6400, 0, 6480, 0, 6560, 0, 6640, 0, 6720, 0, 6800, 0, 6880, 0, 6960, 0, 7040, 0, 7120, 0, 7200, 0, 7280, 0, 7360, 0, 7440, 0, 7520, 0, 7600, 0, 7680, 0, 7760, 0, 7840, 0, 7920, 0, 8000, 0, 8080, 0, 8160, 0, 8240, 0, 8320, 0, 8400, 0, 8480, 0, 8560, 0, 8640, 0, 8720, 0, 8800, 0, 8880, 0, 8960, 0, 9040, 0, 9120, 0, 9200, 0, 9280, 0, 9360, 0, 9440, 0, 9520, 0, 9600, 0, 9680, 0, 9760, 0, 9840, 0, 9920, 0, 10000, 0, 10080, 0, 10160, 0, 10240, 0, 10320, 0, 10400, 0, 10480, 0, 10560, 0, 10640, 0, 10720, 0, 10800, 0, 10880, 0, 10960, 0, 11040, 0, 11120, 0, 11200, 0, 11280, 0, 11360, 0, 11440, 0, 11520, 0, 11600, 0, 11680, 0, 11760, 0, 11840, 0, 11920, 0, 12000, 0, 12080, 0, 12160, 0, 12240, 0, 12320, 0, 12400, 0, 12480, 0, 12560, 0, 12640, 0, 12720, 0, 12800, 0, 12880, 0, 12960, 0, 13040, 0, 13120, 0, 13200, 0, 13280, 0, 13360, 0, 13440, 0, 13520, 0, 13600, 0, 13680, 0, 13760, 0, 13840, 0, 13920, 0, 14000, 0, 14080, 0, 14160, 0, 14240, 0, 14320, 0, 14400, 0, 14480, 0, 14560, 0, 14640, 0, 14720, 0, 14800, 0, 14880, 0, 14960, 0, 15040, 0, 15120, 0, 15200, 0, 15280, 0, 15360, 0, 15440, 0, 15520, 0, 15600, 0, 15680, 0, 15760, 0, 15840, 0, 15920, 0, 16000, 0, 16080, 0, 16160, 0, 16240, 0, 16320, 0, 16400, 0, 16480, 0, 16560, 0, 16640, 0, 16720, 0, 16800, 0, 16880, 0, 16960, 0, 17040, 0, 17120, 0, 17200, 0, 17280, 0, 17360, 0, 17440, 0, 17520, 0, 17600, 0, 17680, 0, 17760, 0, 17840, 0, 17920, 0, 18000, 0, 18080, 0, 18160, 0, 18240, 0, 18320, 0, 18400, 0, 18480, 0, 18560, 0, 18640, 0, 18720, 0, 18800, 0, 18880, 0, 18960, 0, 19040, 0, 19120, 0, 19200, 0, 19280, 0, 19360, 0, 19440, 0, 19520, 0, 19600, 0, 19680, 0, 19760, 0, 19840, 0, 19920, 0, 20000, 0, 20080, 0, 20160, 0, 20240, 0, 20320, 0, 20400, 0, 20480, 0, 20560, 0, 20640, 0, 20720, 0, 20800, 0, 20880, 0, 20960, 0, 21040, 0, 21120, 0, 21200, 0, 21280, 0, 21360, 0, 21440, 0, 21520, 0, 21600, 0, 21680, 0, 21760, 0, 21840, 0, 21920, 0, 22000, 0, 22080, 0, 22160, 0, 22240, 0, 22320, 0, 22400, 0, 22480, 0, 22560, 0, 22640, 0, 22720, 0, 22800, 0, 22880, 0, 22960, 0, 23040, 0, 23120, 0, 23200, 0, 23280, 0, 23360, 0, 23440, 0, 23520, 0, 23600, 0, 23680, 0, 23760, 0, 23840, 0, 23920, 0, 24000, 0, 24080, 0, 24160, 0, 24240, 0, 24320, 0, 24400, 0, 24480, 0, 24560, 0, 24640, 0, 24720, 0, 24800, 0, 24880, 0, 24960, 0, 25040, 0, 25120, 0, 25200, 0, 25280, 0, 25360, 0, 25440, 0, 25520, 0, 25600, 0, 25680, 0, 25760, 0, 25840, 0, 25920, 0, 26000, 0, 26080, 0, 26160, 0, 26240, 0, 26320, 0, 26400, 0, 26480, 0, 26560, 0, 26640, 0, 26720, 0, 26800, 0, 26880, 0, 26960, 0, 27040, 0, 27120, 0, 27200, 0, 27280, 0, 27360, 0, 27440, 0, 27520, 0, 27600, 0, 27680, 0, 27760, 0, 27840, 0, 27920, 0, 28000, 0, 28080, 0, 28160, 0, 28240, 0, 28320, 0, 28400, 0, 28480, 0, 28560, 0, 28640, 0, 28720, 0, 28800, 0, 28880, 0, 28960, 0, 29040, 0, 29120, 0, 29200, 0, 29280, 0, 29360, 0, 29440, 0, 29520, 0, 29600, 0, 29680, 0, 29760, 0, 29840, 0, 29920, 0, 30000, 0, 30080, 0, 30160, 0, 30240, 0, 30320, 0, 30400, 0, 30480, 0, 30560, 0, 30640, 0, 30720, 0, 30800, 0, 30880, 0, 30960, 0, 31040, 0, 31120, 0, 31200, 0, 31280, 0, 31360, 0, 31440, 0, 31520, 0, 31600, 0, 31680, 0, 31760, 0, 31840, 0, 31920, 0, 32000, 0, 32080, 0, 32160, 0, 32240, 0, 32320, 0, 32400, 0, 32480, 0, 32560, 0, 32640, 0, 32720, 0, 32800, 0, 32880, 0, 32960, 0, 33040, 0, 33120, 0, 33200, 0, 33280, 0, 33360, 0, 33440, 0, 33520, 0, 33600, 0, 33680, 0, 33760, 0, 33840, 0, 33920, 0, 34000, 0, 34080, 0, 34160, 0, 34240, 0, 34320, 0, 34400, 0, 34480, 0, 34560, 0, 34640, 0, 34720, 0, 34800, 0, 34880, 0, 34960, 0, 35040, 0, 35120, 0, 35200, 0, 35280, 0, 35360, 0, 35440, 0, 35520, 0, 35600, 0, 35680, 0, 35760, 0, 35840, 0, 35920, 0, 36000, 0, 36080, 0, 36160, 0, 36240, 0, 36320, 0, 36400, 0, 36480, 0, 36560, 0, 36640, 0, 36720, 0, 36800, 0, 36880, 0, 36960, 0, 37040, 0, 37120, 0, 37200, 0, 37280, 0, 37360, 0, 37440, 0, 37520, 0, 37600, 0, 37680, 0, 37760, 0, 37840, 0, 37920, 0, 38000, 0, 38080, 0, 38160, 0, 38240, 0, 38320, 0, 38400, 0, 38480, 0, 38560, 0, 38640, 0, 38720, 0, 38800, 0, 38880, 0, 38960, 0, 39040, 0, 39120, 0, 39200, 0, 39280, 0, 39360, 0, 39440, 0, 39520, 0, 39600, 0, 39680, 0, 39760, 0, 39840, 0, 39920, 0, 40000, 0, 40080, 0, 40160, 0, 40240, 0, 40320, 0, 40400, 0, 40480, 0, 40560, 0, 40640, 0, 40720, 0, 40800, 0, 40880, 0, 40960, 0, 41040, 0, 41120, 0, 41200, 0, 41280, 0, 41360, 0, 41440, 0, 41520, 0, 41600, 0, 41680, 0, 41760, 0, 41840, 0, 41920, 0, 42000, 0, 42080, 0, 42160, 0, 42240, 0, 42320, 0, 42400, 0, 42480, 0, 42560, 0, 42640, 0, 42720, 0, 42800, 0, 42880, 0, 42960, 0, 43040, 0, 43120, 0, 43200, 0, 43280, 0, 43360, 0, 43440, 0, 43520, 0, 43600, 0, 43680, 0, 43760, 0, 43840, 0, 43920, 0, 44000, 0, 44080, 0, 44160, 0, 44240, 0, 44320, 0, 44400, 0, 44480, 0, 44560, 0, 44640, 0, 44720, 0, 44800, 0, 44880, 0, 44960, 0, 45040, 0, 45120, 0, 45200, 0, 45280, 0, 45360, 0, 45440, 0, 45520, 0, 45600, 0, 45680, 0, 45760, 0, 45840, 0, 45920, 0, 46000, 0, 46080, 0, 46160, 0, 46240, 0, 46320, 0, 46400, 0, 46480, 0, 46560, 0, 46640, 0, 46720, 0, 46800, 0, 46880, 0, 46960, 0, 47040, 0, 47120, 0, 47200, 0, 47280, 0, 47360, 0, 47440, 0, 47520, 0, 47600, 0, 47680, 0, 47760, 0, 47840, 0, 47920, 0, 48000, 0, 48080, 0, 48160, 0, 48240, 0, 48320, 0, 48400, 0, 48480, 0, 48560, 0, 48640, 0, 48720, 0, 48800, 0, 48880, 0, 48960, 0, 49040, 0, 49120, 0, 49200, 0, 49280, 0, 49360, 0, 49440, 0, 49520, 0, 49600, 0, 49680, 0, 49760, 0, 49840, 0, 49920, 0, 50000, 0, 50080, 0, 50160, 0, 50240, 0, 50320, 0, 50400, 0, 50480, 0, 50560, 0, 50640, 0, 50720, 0, 50800, 0, 50880, 0, 50960, 0, 51040, 0, 51120, 0, 51200, 0, 51280, 0, 51360, 0, 51440, 0, 51520, 0, 51600, 0, 51680, 0, 51760, 0, 51840, 0, 51920, 0, 52000, 0, 52080, 0, 52160, 0, 52240, 0, 52320, 0, 52400, 0, 52480, 0, 52560, 0, 52640, 0, 52720, 0, 52800, 0, 52880, 0, 52960, 0, 53040, 0, 53120, 0, 53200, 0, 53280, 0, 53360, 0, 53440, 0, 53520, 0, 53600, 0, 53680, 0, 53760, 0, 53840, 0, 53920, 0, 54000, 0, 54080, 0, 54160, 0, 54240, 0, 54320, 0, 54400, 0, 54480, 0, 54560, 0, 54640, 0, 54720, 0, 54800, 0, 54880, 0, 54960, 0, 55040, 0, 55120, 0, 55200, 0, 55280, 0, 55360, 0, 55440, 0, 55520, 0, 55600, 0, 55680, 0, 55760, 0, 55840, 0, 55920, 0, 56000, 0, 56080, 0, 56160, 0, 56240, 0, 56320, 0, 56400, 0, 56480, 0, 56560, 0, 56640, 0, 56720, 0, 56800, 0, 56880, 0, 56960, 0, 57040, 0, 57120, 0, 57200, 0, 57280, 0, 57360, 0, 57440, 0, 57520, 0, 57600, 0, 57680, 0, 57760, 0, 57840, 0, 57920, 0, 58000, 0, 58080, 0, 58160, 0, 58240, 0, 58320, 0, 58400, 0, 58480, 0, 58560, 0, 58640, 0, 58720, 0, 58800, 0, 58880, 0, 58960, 0, 59040, 0, 59120, 0, 59200, 0, 59280, 0, 59360, 0, 59440, 0, 59520, 0, 59600, 0, 59680, 0, 59760, 0, 59840, 0, 59920, 0, 60000, 0, 60080, 0, 60160, 0, 60240, 0, 60320, 0, 60400, 0, 60480, 0, 60560, 0, 60640, 0, 60720, 0, 60800, 0, 60880, 0, 60960, 0, 61040, 0, 61120, 0, 61200, 0, 61280, 0, 61360, 0, 61440, 0, 61520, 0, 61600, 0, 61680, 0, 61760, 0, 61840, 0, 61920, 0, 62000, 0, 62080, 0, 62160, 0, 62240, 0, 62320, 0, 62400, 0, 62480, 0, 62560, 0, 62640, 0, 62720, 0, 62800, 0, 62880, 0, 62960, 0, 63040, 0, 63120, 0, 63200, 0, 63280, 0, 63360, 0, 63440, 0, 63520, 0, 63600, 0, 63680, 0, 63760, 0, 63840, 0, 63920, 0, 64000, 0, 64080, 0, 64160, 0, 64240, 0, 64320, 0, 64400, 0, 64480, 0, 64560, 0, 64640, 0, 64720, 0, 64800, 0, 64880, 0, 64960, 0, 65040, 0, 65120, 0, 65200, 0, 65280, 0, 65360, 0, 65440, 0, 65520, 0, 65600, 0, 65680, 0, 65760, 0, 65840, 0, 65920, 0, 66000, 0, 66080, 0, 66160, 0, 66240, 0, 66320, 0, 66400, 0, 66480, 0, 66560, 0, 66640, 0, 66720, 0, 66800, 0, 66880, 0, 66960, 0, 67040, 0, 67120, 0, 67200, 0, 67280, 0, 67360, 0, 67440, 0, 67520, 0, 67600, 0, 67680, 0, 67760, 0, 67840, 0, 67920, 0, 68000, 0, 68080, 0, 68160, 0, 68240, 0, 68320, 0, 68400, 0, 68480, 0, 68560, 0, 68640, 0, 68720, 0, 68800, 0, 68880, 0, 68960, 0, 69040, 0, 69120, 0, 69200, 0, 69280, 0, 69360, 0, 69440, 0, 69520, 0, 69600, 0, 69680, 0, 69760, 0, 69840, 0, 69920, 0, 70000, 0, 70080, 0, 70160, 0, 70240, 0, 70320, 0, 70400, 0, 70480, 0, 70560, 0, 70640, 0, 70720, 0, 70800, 0, 70880, 0, 70960, 0, 71040, 0, 71120, 0, 71200, 0, 71280, 0, 71360, 0, 71440, 0, 71520, 0, 71600, 0, 71680, 0, 71760, 0, 71840, 0, 71920, 0, 72000, 0, 72080, 0, 72160, 0, 72240, 0, 72320, 0, 72400, 0, 72480, 0, 72560, 0, 72640, 0, 72720, 0, 72800, 0, 72880, 0, 72960, 0, 73040, 0, 73120, 0, 73200, 0, 73280, 0, 73360, 0, 73440, 0, 73520, 0, 73600, 0, 73680, 0, 73760, 0, 73840, 0, 73920, 0, 74000, 0, 74080, 0, 74160, 0, 74240, 0, 74320, 0, 74400, 0, 74480, 0, 74560, 0, 74640, 0, 74720, 0, 74800, 0, 74880, 0, 74960, 0, 75040, 0, 75120, 0, 75200, 0, 75280, 0, 75360, 0, 75440, 0, 75520, 0, 75600, 0, 75680, 0, 75760, 0, 75840, 0, 75920, 0, 76000, 0, 76080, 0, 76160, 0, 76240, 0, 76320, 0, 76400, 0, 76480, 0, 76560, 0, 76640, 0, 76720, 0, 76800, 0, 76880, 0, 76960, 0, 77040, 0, 77120, 0, 77200, 0, 77280, 0, 77360, 0, 77440, 0, 77520, 0, 77600, 0, 77680, 0, 77760, 0, 77840, 0, 77920, 0, 78000, 0, 78080, 0, 78160, 0, 78240, 0, 78320, 0, 78400, 0, 78480, 0, 78560, 0, 78640, 0, 78720, 0, 78800, 0, 78880, 0, 78960, 0, 79040, 0, 79120, 0, 79200, 0, 79280, 0, 79360, 0, 79440, 0, 79520, 0, 79600, 0, 79680, 0, 79760, 0, 79840, 0, 79920, 0, 80000, 0, 80080, 0, 80160, 0, 80240, 0, 80320, 0, 80400, 0, 80480, 0, 80560, 0, 80640, 0, 80720, 0, 80800, 0, 80880, 0, 80960, 0, 81040, 0, 81120, 0, 81200, 0, 81280, 0, 81360, 0, 81440, 0, 81520, 0, 81600, 0, 81680, 0, 81760, 0, 81840, 0, 81920, 0, 82000, 0, 82080, 0, 82160, 0, 82240, 0, 82320, 0, 82400, 0, 82480, 0, 82560, 0, 82640, 0, 82720, 0, 82800, 0, 82880, 0, 82960, 0, 83040, 0, 83120, 0, 83200, 0, 83280, 0, 83360, 0, 83440, 0, 83520, 0, 83600, 0, 83680, 0, 83760, 0, 83840, 0, 83920, 0, 84000, 0, 84080, 0, 84160, 0, 84240, 0, 84320, 0, 84400, 0, 84480, 0, 84560, 0, 84640, 0, 84720, 0, 84800, 0, 84880, 0, 84960, 0, 85040, 0, 85120, 0, 85200, 0, 85280, 0, 85360, 0, 85440, 0, 85520, 0, 85600, 0, 85680, 0, 85760, 0, 85840, 0, 85920, 0, 86000, 0, 86080, 0, 86160, 0, 86240, 0, 86320, 0, 86400, 0, 86480, 0, 86560, 0, 86640, 0, 86720, 0, 86800, 0, 86880, 0, 86960, 0, 87040, 0, 87120, 0, 87200, 0, 87280, 0, 87360, 0, 87440, 0, 87520, 0, 87600, 0, 87680, 0, 87760, 0, 87840, 0, 87920, 0, 88000, 0, 88080, 0, 88160, 0, 88240, 0, 88320, 0, 88400, 0, 88480, 0, 88560, 0, 88640, 0, 88720, 0, 88800, 0, 88880, 0, 88960, 0, 89040, 0, 89120, 0, 89200, 0, 89280, 0, 89360, 0, 89440, 0, 89520, 0, 89600, 0, 89680, 0, 89760, 0, 89840, 0, 89920, 0, 90000, 0, 90080, 0, 90160, 0, 90240, 0, 90320, 0, 90400, 0, 90480, 0, 90560, 0, 90640, 0, 90720, 0, 90800, 0, 90880, 0, 90960, 0, 91040, 0, 91120, 0, 91200, 0, 91280, 0, 91360, 0, 91440, 0, 91520, 0, 91600, 0, 91680, 0, 91760, 0, 91840, 0, 91920, 0, 92000, 0, 92080, 0, 92160, 0, 92240, 0, 92320, 0, 92400, 0, 92480, 0, 92560, 0, 92640, 0, 92720, 0, 92800, 0, 92880, 0, 92960, 0, 93040, 0, 93120, 0, 93200, 0, 93280, 0, 93360, 0, 93440, 0, 93520, 0, 93600, 0, 93680, 0, 93760, 0, 93840, 0, 93920, 0, 94000, 0, 94080, 0, 94160, 0, 94240, 0, 94320, 0, 94400, 0, 94480, 0, 94560, 0, 94640, 0, 94720, 0, 94800, 0, 94880, 0, 94960, 0, 95040, 0, 95120, 0, 95200, 0, 95280, 0, 95360, 0, 95440, 0, 95520, 0, 95600, 0, 95680, 0, 95760, 0, 95840, 0, 95920, 0, 96000, 0, 96080, 0, 96160, 0, 96240, 0, 96320, 0, 96400, 0, 96480, 0, 96560, 0, 96640, 0, 96720, 0, 96800, 0, 96880, 0, 96960, 0, 97040, 0, 97120, 0, 97200, 0, 97280, 0, 97360, 0, 97440, 0, 97520, 0, 97600, 0, 97680, 0, 97760, 0, 97840, 0, 97920, 0, 98000, 0, 98080, 0, 98160, 0, 98240, 0, 98320, 0, 98400, 0, 98480, 0, 98560, 0, 98640, 0, 98720, 0, 98800, 0, 98880, 0, 98960, 0, 99040, 0, 99120, 0, 99200, 0, 99280, 0, 99360, 0, 99440, 0, 99520, 0, 99600, 0, 99680, 0, 99760, 0, 99840, 0, 99920, 0, 100000, 0, 100080, 0, 100160, 0, 100240, 0, 100320, 0, 100400, 0, 100480, 0, 100560, 0, 100640, 0, 100720, 0, 100800, 0, 100880, 0, 100960, 0, 101040, 0, 101120, 0, 101200, 0, 101280, 0, 101360, 0, 101440, 0, 101520, 0, 101600, 0, 101680, 0, 101760, 0, 101840, 0, 101920, 0, 102000, 0, 102080, 0, 102160, 0, 102240, 0, 102320, 0, 102400, 0, 102480, 0, 102560, 0, 102640, 0, 102720, 0, 102800, 0, 102880, 0, 102960, 0, 103040, 0, 103120, 0, 103200, 0, 103280, 0, 103360, 0, 103440, 0, 103520, 0, 103600, 0, 103680, 0, 103760, 0, 103840, 0, 103920, 0, 104000, 0, 104080, 0, 104160, 0, 104240, 0, 104320, 0, 104400, 0, 104480, 0, 104560, 0, 104640, 0, 104720, 0, 104800, 0, 104880, 0, 104960, 0, 105040, 0, 105120, 0, 105200, 0, 105280, 0, 105360, 0, 105440, 0, 105520, 0, 105600, 0, 105680, 0, 105760, 0, 105840, 0, 105920, 0, 106000, 0, 106080, 0, 106160, 0, 106240, 0, 106320, 0, 106400, 0, 106480, 0, 106560, 0, 106640, 0, 106720, 0, 106800, 0, 106880, 0, 106960, 0, 107040, 0, 107120, 0, 107200, 0, 107280, 0, 107360, 0, 107440, 0, 107520, 0, 107600, 0, 107680, 0, 107760, 0, 107840, 0, 107920, 0, 108000, 0, 108080, 0, 108160, 0, 108240, 0, 108320, 0, 108400, 0, 108480, 0, 108560, 0, 108640, 0, 108720, 0, 108800, 0, 108880, 0, 108960, 0, 109040, 0, 109120, 0, 109200, 0, 109280, 0, 109360, 0, 109440, 0, 109520, 0, 109600, 0, 109680, 0, 109760, 0, 109840, 0, 109920, 0, 110000, 0, 110080, 0, 110160, 0, 110240, 0, 110320, 0, 110400, 0, 110480, 0, 110560, 0, 110640, 0, 110720, 0, 110800, 0, 110880, 0, 110960, 0, 111040, 0, 111120, 0, 111200, 0, 111280, 0, 111360, 0, 111440, 0, 111520, 0, 111600, 0, 111680, 0, 111760, 0, 111840, 0, 111920, 0, 112000, 0, 112080, 0, 112160, 0, 112240, 0, 112320, 0, 112400, 0, 112480, 0, 112560, 0, 112640, 0, 112720, 0, 112800, 0, 112880, 0, 112960, 0, 113040, 0, 113120, 0, 113200, 0, 113280, 0, 113360, 0, 113440, 0, 113520, 0, 113600, 0, 113680, 0, 113760, 0, 113840, 0, 113920, 0, 114000, 0, 114080, 0, 114160, 0, 114240, 0, 114320, 0, 114400, 0, 114480, 0, 114560, 0, 114640, 0, 114720, 0, 114800, 0, 114880, 0, 114960, 0, 115040, 0, 115120, 0, 115200, 0, 115280, 0, 115360, 0, 115440, 0, 115520, 0, 115600, 0, 115680, 0, 115760, 0, 115840, 0, 115920, 0, 116000, 0, 116080, 0, 116160, 0, 116240, 0, 116320, 0, 116400, 0, 116480, 0, 116560, 0, 116640, 0, 116720, 0, 116800, 0, 116880, 0, 116960, 0, 117040, 0, 117120, 0, 117200, 0, 117280, 0, 117360, 0, 117440, 0, 117520, 0, 117600, 0, 117680, 0, 117760, 0, 117840, 0, 117920, 0, 118000, 0, 118080, 0, 118160, 0, 118240, 0, 118320, 0, 118400, 0, 118480, 0, 118560, 0, 118640, 0, 118720, 0, 118800, 0, 118880, 0, 118960, 0, 119040, 0, 119120, 0, 119200, 0, 119280, 0, 119360, 0, 119440, 0, 119520, 0, 119600, 0, 119680, 0, 119760, 0, 119840, 0, 119920, 0, 120000, 0, 120080, 0, 120160, 0, 120240, 0, 120320, 0, 120400, 0, 120480, 0, 120560, 0, 120640, 0, 120720, 0, 120800, 0, 120880, 0, 120960, 0, 121040, 0, 121120, 0, 121200, 0, 121280, 0, 121360, 0, 121440, 0, 121520, 0, 121600, 0, 121680, 0, 121760, 0, 121840, 0, 121920, 0, 122000, 0, 122080, 0, 122160, 0, 122240, 0, 122320, 0, 122400, 0, 122480, 0, 122560, 0, 122640, 0, 122720, 0, 122800, 0, 122880, 0, 122960, 0, 123040, 0, 123120, 0, 123200, 0, 123280, 0, 123360, 0, 123440, 0, 123520, 0, 123600, 0, 123680, 0, 123760, 0, 123840, 0, 123920, 0, 124000, 0, 124080, 0, 124160, 0, 124240, 0, 124320, 0, 124400, 0, 124480, 0, 124560, 0, 124640, 0, 124720, 0, 124800, 0, 124880, 0, 124960, 0, 125040, 0, 125120, 0, 125200, 0, 125280, 0, 125360, 0, 125440, 0, 125520, 0, 125600, 0, 125680, 0, 125760, 0, 125840, 0, 125920, 0, 126000, 0, 126080, 0, 126160, 0, 126240, 0, 126320, 0, 126400, 0, 126480, 0, 126560, 0, 126640, 0, 126720, 0, 126800, 0, 126880, 0, 126960, 0, 127040, 0, 127120, 0, 127200, 0, 127280, 0, 127360, 0, 127440, 0, 127520, 0, 127600, 0, 127680, 0, 127760, 0, 127840, 0, 127920, 0, 128000, 0, 128080, 0, 128160, 0, 128240, 0, 128320, 0, 128400, 0, 128480, 0, 128560, 0, 128640, 0, 128720, 0, 128800, 0, 128880, 0, 128960, 0, 129040, 0, 129120, 0, 129200, 0, 129280, 0, 129360, 0, 129440, 0, 129520, 0, 129600, 0, 129680, 0, 129760, 0, 129840, 0, 129920, 0, 130000, 0, 130080, 0, 130160, 0, 130240, 0, 130320, 0, 130400, 0, 130480, 0, 130560, 0, 130640, 0, 130720, 0, 130800, 0, 130880, 0, 130960, 0, 131040, 0, 131120, 0, 131200, 0, 131280, 0, 131360, 0, 131440, 0, 131520, 0, 131600, 0, 131680, 0, 131760, 0, 131840, 0, 131920, 0, 132000, 0, 132080, 0, 132160, 0, 132240, 0, 132320, 0, 132400, 0, 132480, 0, 132560, 0, 132640, 0, 132720, 0, 132800, 0, 132880, 0, 132960, 0, 133040, 0, 133120, 0, 133200, 0, 133280, 0, 133360, 0, 133440, 0, 133520, 0, 133600, 0, 133680, 0, 133760, 0, 133840, 0, 133920, 0, 134000, 0, 134080, 0, 134160, 0, 134240, 0, 134320, 0, 134400, 0, 134480, 0, 134560, 0, 134640, 0, 134720, 0, 134800, 0, 134880, 0, 134960, 0, 135040, 0, 135120, 0, 135200, 0, 135280, 0, 135360, 0, 135440, 0, 135520, 0, 135600, 0, 135680, 0, 135760, 0, 135840, 0, 135920, 0, 136000, 0, 136080, 0, 136160, 0, 136240, 0, 136320, 0, 136400, 0, 136480, 0, 136560, 0, 136640, 0, 136720, 0, 136800, 0, 136880, 0, 136960, 0, 137040, 0, 137120, 0, 137200, 0, 137280, 0, 137360, 0, 137440, 0, 137520, 0, 137600, 0, 137680, 0, 137760, 0, 137840, 0, 137920, 0, 138000, 0, 138080, 0, 138160, 0, 138240, 0, 138320, 0, 138400, 0, 138480, 0, 138560, 0, 138640, 0, 138720, 0, 138800, 0, 138880, 0, 138960, 0, 139040, 0, 139120, 0, 139200, 0, 139280, 0, 139360, 0, 139440, 0, 139520, 0, 139600, 0, 139680, 0, 139760, 0, 139840, 0, 139920, 0, 140000, 0, 140080, 0, 140160, 0, 140240, 0, 140320, 0, 140400, 0, 140480, 0, 140560, 0, 140640, 0, 140720, 0, 140800, 0, 140880, 0, 140960, 0, 141040, 0, 141120, 0, 141200, 0, 141280, 0, 141360, 0, 141440, 0, 141520, 0, 141600, 0, 141680, 0, 141760, 0, 141840, 0, 141920, 0, 142000, 0, 142080, 0, 142160, 0, 142240, 0, 142320, 0, 142400, 0, 142480, 0, 142560, 0, 142640, 0, 142720, 0, 142800, 0, 142880, 0, 142960, 0, 143040, 0, 143120, 0, 143200, 0, 143280, 0, 143360, 0, 143440, 0, 143520, 0, 143600, 0, 143680, 0, 143760, 0, 143840, 0, 143920, 0, 144000, 0, 144080, 0, 144160, 0, 144240, 0, 144320, 0, 144400, 0, 144480, 0, 144560, 0, 144640, 0, 144720, 0, 144800, 0, 144880, 0, 144960, 0, 145040, 0, 145120, 0, 145200, 0, 145280, 0, 145360, 0, 145440, 0, 145520, 0, 145600, 0, 145680, 0, 145760, 0, 145840, 0, 145920, 0, 146000, 0, 146080, 0, 146160, 0, 146240, 0, 146320, 0, 146400, 0, 146480, 0, 146560, 0, 146640, 0, 146720, 0, 146800, 0, 146880, 0, 146960, 0, 147040, 0, 147120, 0, 147200, 0, 147280, 0, 147360, 0, 147440, 0, 147520, 0, 147600, 0, 147680, 0, 147760, 0, 147840, 0, 147920, 0, 148000, 0, 148080, 0, 148160, 0, 148240, 0, 148320, 0, 148400, 0, 148480, 0, 148560, 0, 148640, 0, 148720, 0, 148800, 0, 148880, 0, 148960, 0, 149040, 0, 149120, 0, 149200, 0, 149280, 0, 149360, 0, 149440, 0, 149520, 0, 149600, 0, 149680, 0, 149760, 0, 149840, 0, 149920, 0, 150000, 0, 150080, 0, 150160, 0, 150240, 0, 150320, 0, 150400, 0, 150480, 0, 150560, 0, 150640, 0, 150720, 0, 150800, 0, 150880, 0, 150960, 0, 151040, 0, 151120, 0, 151200, 0, 151280, 0, 151360, 0, 151440, 0, 151520, 0, 151600, 0, 151680, 0, 151760, 0, 151840, 0, 151920, 0, 152000, 0, 152080, 0, 152160, 0, 152240, 0, 152320, 0, 152400, 0, 152480, 0, 152560, 0, 152640, 0, 152720, 0, 152800, 0, 152880, 0, 152960, 0, 153040, 0, 153120, 0, 153200, 0, 153280, 0, 153360, 0, 153440, 0, 153520, 0, 153600, 0, 153680, 0, 153760, 0, 153840, 0, 153920, 0, 154000, 0, 154080, 0, 154160, 0, 154240, 0, 154320, 0, 154400, 0, 154480, 0, 154560, 0, 154640, 0, 154720, 0, 154800, 0, 154880, 0, 154960, 0, 155040, 0, 155120, 0, 155200, 0, 155280, 0, 155360, 0, 155440, 0, 155520, 0, 155600, 0, 155680, 0, 155760, 0, 155840, 0, 155920, 0, 156000, 0, 156080, 0, 156160, 0, 156240, 0, 156320, 0, 156400, 0, 156480, 0, 156560, 0, 156640, 0, 156720, 0, 156800, 0, 156880, 0, 156960, 0, 157040, 0, 157120, 0, 157200, 0, 157280, 0, 157360, 0, 157440, 0, 157520, 0, 157600, 0, 157680, 0, 157760, 0, 157840, 0, 157920, 0, 158000, 0, 158080, 0, 158160, 0, 158240, 0, 158320, 0, 158400, 0, 158480, 0, 158560, 0, 158640, 0, 158720, 0, 158800, 0, 158880, 0, 158960, 0, 159040, 0, 159120, 0, 159200, 0, 159280, 0, 159360, 0, 159440, 0, 159520, 0, 159600, 0, 159680, 0, 159760, 0, 159840, 0, 159920, 0, 159996, 0, 160000, 8000, 0, 8000)
script = ExtResource("2_xhucn")

[node name="MiddleLane" type="Node2D" parent="." unique_id=108299770]
y_sort_enabled = true
position = Vector2(0, 600)

[node name="DestructibleGround" type="Polygon2D" parent="MiddleLane" unique_id=633153304]
z_index = -5
texture_repeat = 2
color = Color(1, 1, 1, 0)
texture = ExtResource("3_0o2pu")
polygon = PackedVector2Array(0, 0, 20, 0, 40, 0, 60, 0, 80, 0, 100, 0, 120, 0, 140, 0, 160, 0, 180, 0, 200, 0, 220, 0, 240, 0, 260, 0, 280, 0, 300, 0, 320, 0, 340, 0, 360, 0, 380, 0, 400, 0, 420, 0, 440, 0, 460, 0, 480, 0, 500, 0, 520, 0, 540, 0, 560, 0, 580, 0, 600, 0, 620, 0, 640, 0, 660, 0, 680, 0, 700, 0, 720, 0, 740, 0, 760, 0, 780, 0, 800, 0, 820, 0, 840, 0, 860, 0, 880, 0, 900, 0, 920, 0, 940, 0, 960, 0, 980, 0, 1000, 0, 1020, 0, 1040, 0, 1060, 0, 1080, 0, 1100, 0, 1120, 0, 1140, 0, 1160, 0, 1180, 0, 1200, 0, 1220, 0, 1240, 0, 1260, 0, 1280, 0, 1300, 0, 1320, 0, 1340, 0, 1360, 0, 1380, 0, 1400, 0, 1420, 0, 1440, 0, 1460, 0, 1480, 0, 1500, 0, 1520, 0, 1540, 0, 1560, 0, 1580, 0, 1600, 0, 1620, 0, 1640, 0, 1660, 0, 1680, 0, 1700, 0, 1720, 0, 1740, 0, 1760, 0, 1780, 0, 1800, 0, 1820, 0, 1840, 0, 1860, 0, 1880, 0, 1900, 0, 1920, 0, 1940, 0, 1960, 0, 1980, 0, 2000, 0, 2020, 0, 2040, 0, 2060, 0, 2080, 0, 2100, 0, 2120, 0, 2140, 0, 2160, 0, 2180, 0, 2200, 0, 2220, 0, 2240, 0, 2260, 0, 2280, 0, 2300, 0, 2320, 0, 2340, 0, 2360, 0, 2380, 0, 2400, 0, 2420, 0, 2440, 0, 2460, 0, 2480, 0, 2500, 0, 2520, 0, 2540, 0, 2560, 0, 2580, 0, 2600, 0, 2620, 0, 2640, 0, 2660, 0, 2680, 0, 2700, 0, 2720, 0, 2740, 0, 2760, 0, 2780, 0, 2800, 0, 2820, 0, 2840, 0, 2860, 0, 2880, 0, 2900, 0, 2920, 0, 2940, 0, 2960, 0, 2980, 0, 3000, 0, 3020, 0, 3040, 0, 3060, 0, 3080, 0, 3100, 0, 3120, 0, 3140, 0, 3160, 0, 3180, 0, 3200, 0, 3220, 0, 3240, 0, 3260, 0, 3280, 0, 3300, 0, 3320, 0, 3340, 0, 3360, 0, 3380, 0, 3400, 0, 3420, 0, 3440, 0, 3460, 0, 3480, 0, 3500, 0, 3520, 0, 3540, 0, 3560, 0, 3580, 0, 3600, 0, 3620, 0, 3640, 0, 3660, 0, 3680, 0, 3700, 0, 3720, 0, 3740, 0, 3760, 0, 3780, 0, 3800, 0, 3820, 0, 3840, 0, 3860, 0, 3880, 0, 3900, 0, 3920, 0, 3940, 0, 3960, 0, 3980, 0, 4000, 0, 4020, 0, 4040, 0, 4060, 0, 4080, 0, 4100, 0, 4120, 0, 4140, 0, 4160, 0, 4180, 0, 4200, 0, 4220, 0, 4240, 0, 4260, 0, 4280, 0, 4300, 0, 4320, 0, 4340, 0, 4360, 0, 4380, 0, 4400, 0, 4420, 0, 4440, 0, 4460, 0, 4480, 0, 4500, 0, 4520, 0, 4540, 0, 4560, 0, 4580, 0, 4600, 0, 4620, 0, 4640, 0, 4660, 0, 4680, 0, 4700, 0, 4720, 0, 4740, 0, 4760, 0, 4780, 0, 4800, 0, 4820, 0, 4840, 0, 4860, 0, 4880, 0, 4900, 0, 4920, 0, 4940, 0, 4960, 0, 4980, 0, 5000, 0, 5020, 0, 5040, 0, 5060, 0, 5080, 0, 5100, 0, 5120, 0, 5140, 0, 5160, 0, 5180, 0, 5200, 0, 5220, 0, 5240, 0, 5260, 0, 5280, 0, 5300, 0, 5320, 0, 5340, 0, 5360, 0, 5380, 0, 5400, 0, 5420, 0, 5440, 0, 5460, 0, 5480, 0, 5500, 0, 5520, 0, 5540, 0, 5560, 0, 5580, 0, 5600, 0, 5620, 0, 5640, 0, 5660, 0, 5680, 0, 5700, 0, 5720, 0, 5740, 0, 5760, 0, 5780, 0, 5800, 0, 5820, 0, 5840, 0, 5860, 0, 5880, 0, 5900, 0, 5920, 0, 5940, 0, 5960, 0, 5980, 0, 6000, 0, 6020, 0, 6040, 0, 6060, 0, 6080, 0, 6100, 0, 6120, 0, 6140, 0, 6160, 0, 6180, 0, 6200, 0, 6220, 0, 6240, 0, 6260, 0, 6280, 0, 6300, 0, 6320, 0, 6340, 0, 6360, 0, 6380, 0, 6400, 0, 6420, 0, 6440, 0, 6460, 0, 6480, 0, 6500, 0, 6520, 0, 6540, 0, 6560, 0, 6580, 0, 6600, 0, 6620, 0, 6640, 0, 6660, 0, 6680, 0, 6700, 0, 6720, 0, 6740, 0, 6760, 0, 6780, 0, 6800, 0, 6820, 0, 6840, 0, 6860, 0, 6880, 0, 6900, 0, 6920, 0, 6940, 0, 6960, 0, 6980, 0, 7000, 0, 7020, 0, 7040, 0, 7060, 0, 7080, 0, 7100, 0, 7120, 0, 7140, 0, 7160, 0, 7180, 0, 7200, 0, 7220, 0, 7240, 0, 7260, 0, 7280, 0, 7300, 0, 7320, 0, 7340, 0, 7360, 0, 7380, 0, 7400, 0, 7420, 0, 7440, 0, 7460, 0, 7480, 0, 7500, 0, 7520, 0, 7540, 0, 7560, 0, 7580, 0, 7600, 0, 7620, 0, 7640, 0, 7660, 0, 7680, 0, 7700, 0, 7720, 0, 7740, 0, 7760, 0, 7780, 0, 7800, 0, 7820, 0, 7840, 0, 7860, 0, 7880, 0, 7900, 0, 7920, 0, 7940, 0, 7960, 0, 7980, 0, 8000, 0, 8020, 0, 8040, 0, 8060, 0, 8080, 0, 8100, 0, 8120, 0, 8140, 0, 8160, 0, 8180, 0, 8200, 0, 8220, 0, 8240, 0, 8260, 0, 8280, 0, 8300, 0, 8320, 0, 8340, 0, 8360, 0, 8380, 0, 8400, 0, 8420, 0, 8440, 0, 8460, 0, 8480, 0, 8500, 0, 8520, 0, 8540, 0, 8560, 0, 8580, 0, 8600, 0, 8620, 0, 8640, 0, 8660, 0, 8680, 0, 8700, 0, 8720, 0, 8740, 0, 8760, 0, 8780, 0, 8800, 0, 8820, 0, 8840, 0, 8860, 0, 8880, 0, 8900, 0, 8920, 0, 8940, 0, 8960, 0, 8980, 0, 9000, 0, 9020, 0, 9040, 0, 9060, 0, 9080, 0, 9100, 0, 9120, 0, 9140, 0, 9160, 0, 9180, 0, 9200, 0, 9220, 0, 9240, 0, 9260, 0, 9280, 0, 9300, 0, 9320, 0, 9340, 0, 9360, 0, 9380, 0, 9400, 0, 9420, 0, 9440, 0, 9460, 0, 9480, 0, 9500, 0, 9520, 0, 9540, 0, 9560, 0, 9580, 0, 9600, 0, 9620, 0, 9640, 0, 9660, 0, 9680, 0, 9700, 0, 9720, 0, 9740, 0, 9760, 0, 9780, 0, 9800, 0, 9820, 0, 9840, 0, 9860, 0, 9880, 0, 9900, 0, 9920, 0, 9940, 0, 9960, 0, 9980, 0, 10000, 0, 10020, 0, 10040, 0, 10060, 0, 10080, 0, 10100, 0, 10120, 0, 10140, 0, 10160, 0, 10180, 0, 10200, 0, 10220, 0, 10240, 0, 10260, 0, 10280, 0, 10300, 0, 10320, 0, 10340, 0, 10360, 0, 10380, 0, 10400, 0, 10420, 0, 10440, 0, 10460, 0, 10480, 0, 10500, 0, 10520, 0, 10540, 0, 10560, 0, 10580, 0, 10600, 0, 10620, 0, 10640, 0, 10660, 0, 10680, 0, 10700, 0, 10720, 0, 10740, 0, 10760, 0, 10780, 0, 10800, 0, 10820, 0, 10840, 0, 10860, 0, 10880, 0, 10900, 0, 10920, 0, 10940, 0, 10960, 0, 10980, 0, 11000, 0, 11020, 0, 11040, 0, 11060, 0, 11080, 0, 11100, 0, 11120, 0, 11140, 0, 11160, 0, 11180, 0, 11200, 0, 11220, 0, 11240, 0, 11260, 0, 11280, 0, 11300, 0, 11320, 0, 11340, 0, 11360, 0, 11380, 0, 11400, 0, 11420, 0, 11440, 0, 11460, 0, 11480, 0, 11500, 0, 11520, 0, 11540, 0, 11560, 0, 11580, 0, 11600, 0, 11620, 0, 11640, 0, 11660, 0, 11680, 0, 11700, 0, 11720, 0, 11740, 0, 11760, 0, 11780, 0, 11800, 0, 11820, 0, 11840, 0, 11860, 0, 11880, 0, 11900, 0, 11920, 0, 11940, 0, 11960, 0, 11980, 0, 12000, 0, 12020, 0, 12040, 0, 12060, 0, 12080, 0, 12100, 0, 12120, 0, 12140, 0, 12160, 0, 12180, 0, 12200, 0, 12220, 0, 12240, 0, 12260, 0, 12280, 0, 12300, 0, 12320, 0, 12340, 0, 12360, 0, 12380, 0, 12400, 0, 12420, 0, 12440, 0, 12460, 0, 12480, 0, 12500, 0, 12520, 0, 12540, 0, 12560, 0, 12580, 0, 12600, 0, 12620, 0, 12640, 0, 12660, 0, 12680, 0, 12700, 0, 12720, 0, 12740, 0, 12760, 0, 12780, 0, 12800, 0, 12820, 0, 12840, 0, 12860, 0, 12880, 0, 12900, 0, 12920, 0, 12940, 0, 12960, 0, 12980, 0, 13000, 0, 13020, 0, 13040, 0, 13060, 0, 13080, 0, 13100, 0, 13120, 0, 13140, 0, 13160, 0, 13180, 0, 13200, 0, 13220, 0, 13240, 0, 13260, 0, 13280, 0, 13300, 0, 13320, 0, 13340, 0, 13360, 0, 13380, 0, 13400, 0, 13420, 0, 13440, 0, 13460, 0, 13480, 0, 13500, 0, 13520, 0, 13540, 0, 13560, 0, 13580, 0, 13600, 0, 13620, 0, 13640, 0, 13660, 0, 13680, 0, 13700, 0, 13720, 0, 13740, 0, 13760, 0, 13780, 0, 13800, 0, 13820, 0, 13840, 0, 13860, 0, 13880, 0, 13900, 0, 13920, 0, 13940, 0, 13960, 0, 13980, 0, 14000, 0, 14020, 0, 14040, 0, 14060, 0, 14080, 0, 14100, 0, 14120, 0, 14140, 0, 14160, 0, 14180, 0, 14200, 0, 14220, 0, 14240, 0, 14260, 0, 14280, 0, 14300, 0, 14320, 0, 14340, 0, 14360, 0, 14380, 0, 14400, 0, 14420, 0, 14440, 0, 14460, 0, 14480, 0, 14500, 0, 14520, 0, 14540, 0, 14560, 0, 14580, 0, 14600, 0, 14620, 0, 14640, 0, 14660, 0, 14680, 0, 14700, 0, 14720, 0, 14740, 0, 14760, 0, 14780, 0, 14800, 0, 14820, 0, 14840, 0, 14860, 0, 14880, 0, 14900, 0, 14920, 0, 14940, 0, 14960, 0, 14980, 0, 15000, 0, 15020, 0, 15040, 0, 15060, 0, 15080, 0, 15100, 0, 15120, 0, 15140, 0, 15160, 0, 15180, 0, 15200, 0, 15220, 0, 15240, 0, 15260, 0, 15280, 0, 15300, 0, 15320, 0, 15340, 0, 15360, 0, 15380, 0, 15400, 0, 15420, 0, 15440, 0, 15460, 0, 15480, 0, 15500, 0, 15520, 0, 15540, 0, 15560, 0, 15580, 0, 15600, 0, 15620, 0, 15640, 0, 15660, 0, 15680, 0, 15700, 0, 15720, 0, 15740, 0, 15760, 0, 15780, 0, 15800, 0, 15820, 0, 15840, 0, 15860, 0, 15880, 0, 15900, 0, 15920, 0, 15940, 0, 15960, 0, 15980, 0, 16000, 0, 16020, 0, 16040, 0, 16060, 0, 16080, 0, 16100, 0, 16120, 0, 16140, 0, 16160, 0, 16180, 0, 16200, 0, 16220, 0, 16240, 0, 16260, 0, 16280, 0, 16300, 0, 16320, 0, 16340, 0, 16360, 0, 16380, 0, 16400, 0, 16420, 0, 16440, 0, 16460, 0, 16480, 0, 16500, 0, 16520, 0, 16540, 0, 16560, 0, 16580, 0, 16600, 0, 16620, 0, 16640, 0, 16660, 0, 16680, 0, 16700, 0, 16720, 0, 16740, 0, 16760, 0, 16780, 0, 16800, 0, 16820, 0, 16840, 0, 16860, 0, 16880, 0, 16900, 0, 16920, 0, 16940, 0, 16960, 0, 16980, 0, 17000, 0, 17020, 0, 17040, 0, 17060, 0, 17080, 0, 17100, 0, 17120, 0, 17140, 0, 17160, 0, 17180, 0, 17200, 0, 17220, 0, 17240, 0, 17260, 0, 17280, 0, 17300, 0, 17320, 0, 17340, 0, 17360, 0, 17380, 0, 17400, 0, 17420, 0, 17440, 0, 17460, 0, 17480, 0, 17500, 0, 17520, 0, 17540, 0, 17560, 0, 17580, 0, 17600, 0, 17620, 0, 17640, 0, 17660, 0, 17680, 0, 17700, 0, 17720, 0, 17740, 0, 17760, 0, 17780, 0, 17800, 0, 17820, 0, 17840, 0, 17860, 0, 17880, 0, 17900, 0, 17920, 0, 17940, 0, 17960, 0, 17980, 0, 18000, 0, 18020, 0, 18040, 0, 18060, 0, 18080, 0, 18100, 0, 18120, 0, 18140, 0, 18160, 0, 18180, 0, 18200, 0, 18220, 0, 18240, 0, 18260, 0, 18280, 0, 18300, 0, 18320, 0, 18340, 0, 18360, 0, 18380, 0, 18400, 0, 18420, 0, 18440, 0, 18460, 0, 18480, 0, 18500, 0, 18520, 0, 18540, 0, 18560, 0, 18580, 0, 18600, 0, 18620, 0, 18640, 0, 18660, 0, 18680, 0, 18700, 0, 18720, 0, 18740, 0, 18760, 0, 18780, 0, 18800, 0, 18820, 0, 18840, 0, 18860, 0, 18880, 0, 18900, 0, 18920, 0, 18940, 0, 18960, 0, 18980, 0, 19000, 0, 19020, 0, 19040, 0, 19060, 0, 19080, 0, 19100, 0, 19120, 0, 19140, 0, 19160, 0, 19180, 0, 19200, 0, 19220, 0, 19240, 0, 19260, 0, 19280, 0, 19300, 0, 19320, 0, 19340, 0, 19360, 0, 19380, 0, 19400, 0, 19420, 0, 19440, 0, 19460, 0, 19480, 0, 19500, 0, 19520, 0, 19540, 0, 19560, 0, 19580, 0, 19600, 0, 19620, 0, 19640, 0, 19660, 0, 19680, 0, 19700, 0, 19720, 0, 19740, 0, 19760, 0, 19780, 0, 19800, 0, 19820, 0, 19840, 0, 19860, 0, 19880, 0, 19900, 0, 19920, 0, 19940, 0, 19960, 0, 19980, 0, 20000, 0, 20020, 0, 20040, 0, 20060, 0, 20080, 0, 20100, 0, 20120, 0, 20140, 0, 20160, 0, 20180, 0, 20200, 0, 20220, 0, 20240, 0, 20260, 0, 20280, 0, 20300, 0, 20320, 0, 20340, 0, 20360, 0, 20380, 0, 20400, 0, 20420, 0, 20440, 0, 20460, 0, 20480, 0, 20500, 0, 20520, 0, 20540, 0, 20560, 0, 20580, 0, 20600, 0, 20620, 0, 20640, 0, 20660, 0, 20680, 0, 20700, 0, 20720, 0, 20740, 0, 20760, 0, 20780, 0, 20800, 0, 20820, 0, 20840, 0, 20860, 0, 20880, 0, 20900, 0, 20920, 0, 20940, 0, 20960, 0, 20980, 0, 21000, 0, 21020, 0, 21040, 0, 21060, 0, 21080, 0, 21100, 0, 21120, 0, 21140, 0, 21160, 0, 21180, 0, 21200, 0, 21220, 0, 21240, 0, 21260, 0, 21280, 0, 21300, 0, 21320, 0, 21340, 0, 21360, 0, 21380, 0, 21400, 0, 21420, 0, 21440, 0, 21460, 0, 21480, 0, 21500, 0, 21520, 0, 21540, 0, 21560, 0, 21580, 0, 21600, 0, 21620, 0, 21640, 0, 21660, 0, 21680, 0, 21700, 0, 21720, 0, 21740, 0, 21760, 0, 21780, 0, 21800, 0, 21820, 0, 21840, 0, 21860, 0, 21880, 0, 21900, 0, 21920, 0, 21940, 0, 21960, 0, 21980, 0, 22000, 0, 22020, 0, 22040, 0, 22060, 0, 22080, 0, 22100, 0, 22120, 0, 22140, 0, 22160, 0, 22180, 0, 22200, 0, 22220, 0, 22240, 0, 22260, 0, 22280, 0, 22300, 0, 22320, 0, 22340, 0, 22360, 0, 22380, 0, 22400, 0, 22420, 0, 22440, 0, 22460, 0, 22480, 0, 22500, 0, 22520, 0, 22540, 0, 22560, 0, 22580, 0, 22600, 0, 22620, 0, 22640, 0, 22660, 0, 22680, 0, 22700, 0, 22720, 0, 22740, 0, 22760, 0, 22780, 0, 22800, 0, 22820, 0, 22840, 0, 22860, 0, 22880, 0, 22900, 0, 22920, 0, 22940, 0, 22960, 0, 22980, 0, 23000, 0, 23020, 0, 23040, 0, 23060, 0, 23080, 0, 23100, 0, 23120, 0, 23140, 0, 23160, 0, 23180, 0, 23200, 0, 23220, 0, 23240, 0, 23260, 0, 23280, 0, 23300, 0, 23320, 0, 23340, 0, 23360, 0, 23380, 0, 23400, 0, 23420, 0, 23440, 0, 23460, 0, 23480, 0, 23500, 0, 23520, 0, 23540, 0, 23560, 0, 23580, 0, 23600, 0, 23620, 0, 23640, 0, 23660, 0, 23680, 0, 23700, 0, 23720, 0, 23740, 0, 23760, 0, 23780, 0, 23800, 0, 23820, 0, 23840, 0, 23860, 0, 23880, 0, 23900, 0, 23920, 0, 23940, 0, 23960, 0, 23980, 0, 24000, 0, 24020, 0, 24040, 0, 24060, 0, 24080, 0, 24100, 0, 24120, 0, 24140, 0, 24160, 0, 24180, 0, 24200, 0, 24220, 0, 24240, 0, 24260, 0, 24280, 0, 24300, 0, 24320, 0, 24340, 0, 24360, 0, 24380, 0, 24400, 0, 24420, 0, 24440, 0, 24460, 0, 24480, 0, 24500, 0, 24520, 0, 24540, 0, 24560, 0, 24580, 0, 24600, 0, 24620, 0, 24640, 0, 24660, 0, 24680, 0, 24700, 0, 24720, 0, 24740, 0, 24760, 0, 24780, 0, 24800, 0, 24820, 0, 24840, 0, 24860, 0, 24880, 0, 24900, 0, 24920, 0, 24940, 0, 24960, 0, 24980, 0, 25000, 0, 25020, 0, 25040, 0, 25060, 0, 25080, 0, 25100, 0, 25120, 0, 25140, 0, 25160, 0, 25180, 0, 25200, 0, 25220, 0, 25240, 0, 25260, 0, 25280, 0, 25300, 0, 25320, 0, 25340, 0, 25360, 0, 25380, 0, 25400, 0, 25420, 0, 25440, 0, 25460, 0, 25480, 0, 25500, 0, 25520, 0, 25540, 0, 25560, 0, 25580, 0, 25600, 0, 25620, 0, 25640, 0, 25660, 0, 25680, 0, 25700, 0, 25720, 0, 25740, 0, 25760, 0, 25780, 0, 25800, 0, 25820, 0, 25840, 0, 25860, 0, 25880, 0, 25900, 0, 25920, 0, 25940, 0, 25960, 0, 25980, 0, 26000, 0, 26020, 0, 26040, 0, 26060, 0, 26080, 0, 26100, 0, 26120, 0, 26140, 0, 26160, 0, 26180, 0, 26200, 0, 26220, 0, 26240, 0, 26260, 0, 26280, 0, 26300, 0, 26320, 0, 26340, 0, 26360, 0, 26380, 0, 26400, 0, 26420, 0, 26440, 0, 26460, 0, 26480, 0, 26500, 0, 26520, 0, 26540, 0, 26560, 0, 26580, 0, 26600, 0, 26620, 0, 26640, 0, 26660, 0, 26680, 0, 26700, 0, 26720, 0, 26740, 0, 26760, 0, 26780, 0, 26800, 0, 26820, 0, 26840, 0, 26860, 0, 26880, 0, 26900, 0, 26920, 0, 26940, 0, 26960, 0, 26980, 0, 27000, 0, 27020, 0, 27040, 0, 27060, 0, 27080, 0, 27100, 0, 27120, 0, 27140, 0, 27160, 0, 27180, 0, 27200, 0, 27220, 0, 27240, 0, 27260, 0, 27280, 0, 27300, 0, 27320, 0, 27340, 0, 27360, 0, 27380, 0, 27400, 0, 27420, 0, 27440, 0, 27460, 0, 27480, 0, 27500, 0, 27520, 0, 27540, 0, 27560, 0, 27580, 0, 27600, 0, 27620, 0, 27640, 0, 27660, 0, 27680, 0, 27700, 0, 27720, 0, 27740, 0, 27760, 0, 27780, 0, 27800, 0, 27820, 0, 27840, 0, 27860, 0, 27880, 0, 27900, 0, 27920, 0, 27940, 0, 27960, 0, 27980, 0, 28000, 0, 28020, 0, 28040, 0, 28060, 0, 28080, 0, 28100, 0, 28120, 0, 28140, 0, 28160, 0, 28180, 0, 28200, 0, 28220, 0, 28240, 0, 28260, 0, 28280, 0, 28300, 0, 28320, 0, 28340, 0, 28360, 0, 28380, 0, 28400, 0, 28420, 0, 28440, 0, 28460, 0, 28480, 0, 28500, 0, 28520, 0, 28540, 0, 28560, 0, 28580, 0, 28600, 0, 28620, 0, 28640, 0, 28660, 0, 28680, 0, 28700, 0, 28720, 0, 28740, 0, 28760, 0, 28780, 0, 28800, 0, 28820, 0, 28840, 0, 28860, 0, 28880, 0, 28900, 0, 28920, 0, 28940, 0, 28960, 0, 28980, 0, 29000, 0, 29020, 0, 29040, 0, 29060, 0, 29080, 0, 29100, 0, 29120, 0, 29140, 0, 29160, 0, 29180, 0, 29200, 0, 29220, 0, 29240, 0, 29260, 0, 29280, 0, 29300, 0, 29320, 0, 29340, 0, 29360, 0, 29380, 0, 29400, 0, 29420, 0, 29440, 0, 29460, 0, 29480, 0, 29500, 0, 29520, 0, 29540, 0, 29560, 0, 29580, 0, 29600, 0, 29620, 0, 29640, 0, 29660, 0, 29680, 0, 29700, 0, 29720, 0, 29740, 0, 29760, 0, 29780, 0, 29800, 0, 29820, 0, 29840, 0, 29860, 0, 29880, 0, 29900, 0, 29920, 0, 29940, 0, 29960, 0, 29980, 0, 30000, 0, 30020, 0, 30040, 0, 30060, 0, 30080, 0, 30100, 0, 30120, 0, 30140, 0, 30160, 0, 30180, 0, 30200, 0, 30220, 0, 30240, 0, 30260, 0, 30280, 0, 30300, 0, 30320, 0, 30340, 0, 30360, 0, 30380, 0, 30400, 0, 30420, 0, 30440, 0, 30460, 0, 30480, 0, 30500, 0, 30520, 0, 30540, 0, 30560, 0, 30580, 0, 30600, 0, 30620, 0, 30640, 0, 30660, 0, 30680, 0, 30700, 0, 30720, 0, 30740, 0, 30760, 0, 30780, 0, 30800, 0, 30820, 0, 30840, 0, 30860, 0, 30880, 0, 30900, 0, 30920, 0, 30940, 0, 30960, 0, 30980, 0, 31000, 0, 31020, 0, 31040, 0, 31060, 0, 31080, 0, 31100, 0, 31120, 0, 31140, 0, 31160, 0, 31180, 0, 31200, 0, 31220, 0, 31240, 0, 31260, 0, 31280, 0, 31300, 0, 31320, 0, 31340, 0, 31360, 0, 31380, 0, 31400, 0, 31420, 0, 31440, 0, 31460, 0, 31480, 0, 31500, 0, 31520, 0, 31540, 0, 31560, 0, 31580, 0, 31600, 0, 31620, 0, 31640, 0, 31660, 0, 31680, 0, 31700, 0, 31720, 0, 31740, 0, 31760, 0, 31780, 0, 31800, 0, 31820, 0, 31840, 0, 31860, 0, 31880, 0, 31900, 0, 31920, 0, 31940, 0, 31960, 0, 31980, 0, 32000, 0, 32020, 0, 32040, 0, 32060, 0, 32080, 0, 32100, 0, 32120, 0, 32140, 0, 32160, 0, 32180, 0, 32200, 0, 32220, 0, 32240, 0, 32260, 0, 32280, 0, 32300, 0, 32320, 0, 32340, 0, 32360, 0, 32380, 0, 32400, 0, 32420, 0, 32440, 0, 32460, 0, 32480, 0, 32500, 0, 32520, 0, 32540, 0, 32560, 0, 32580, 0, 32600, 0, 32620, 0, 32640, 0, 32660, 0, 32680, 0, 32700, 0, 32720, 0, 32740, 0, 32760, 0, 32780, 0, 32800, 0, 32820, 0, 32840, 0, 32860, 0, 32880, 0, 32900, 0, 32920, 0, 32940, 0, 32960, 0, 32980, 0, 33000, 0, 33020, 0, 33040, 0, 33060, 0, 33080, 0, 33100, 0, 33120, 0, 33140, 0, 33160, 0, 33180, 0, 33200, 0, 33220, 0, 33240, 0, 33260, 0, 33280, 0, 33300, 0, 33320, 0, 33340, 0, 33360, 0, 33380, 0, 33400, 0, 33420, 0, 33440, 0, 33460, 0, 33480, 0, 33500, 0, 33520, 0, 33540, 0, 33560, 0, 33580, 0, 33600, 0, 33620, 0, 33640, 0, 33660, 0, 33680, 0, 33700, 0, 33720, 0, 33740, 0, 33760, 0, 33780, 0, 33800, 0, 33820, 0, 33840, 0, 33860, 0, 33880, 0, 33900, 0, 33920, 0, 33940, 0, 33960, 0, 33980, 0, 34000, 0, 34020, 0, 34040, 0, 34060, 0, 34080, 0, 34100, 0, 34120, 0, 34140, 0, 34160, 0, 34180, 0, 34200, 0, 34220, 0, 34240, 0, 34260, 0, 34280, 0, 34300, 0, 34320, 0, 34340, 0, 34360, 0, 34380, 0, 34400, 0, 34420, 0, 34440, 0, 34460, 0, 34480, 0, 34500, 0, 34520, 0, 34540, 0, 34560, 0, 34580, 0, 34600, 0, 34620, 0, 34640, 0, 34660, 0, 34680, 0, 34700, 0, 34720, 0, 34740, 0, 34760, 0, 34780, 0, 34800, 0, 34820, 0, 34840, 0, 34860, 0, 34880, 0, 34900, 0, 34920, 0, 34940, 0, 34960, 0, 34980, 0, 35000, 0, 35020, 0, 35040, 0, 35060, 0, 35080, 0, 35100, 0, 35120, 0, 35140, 0, 35160, 0, 35180, 0, 35200, 0, 35220, 0, 35240, 0, 35260, 0, 35280, 0, 35300, 0, 35320, 0, 35340, 0, 35360, 0, 35380, 0, 35400, 0, 35420, 0, 35440, 0, 35460, 0, 35480, 0, 35500, 0, 35520, 0, 35540, 0, 35560, 0, 35580, 0, 35600, 0, 35620, 0, 35640, 0, 35660, 0, 35680, 0, 35700, 0, 35720, 0, 35740, 0, 35760, 0, 35780, 0, 35800, 0, 35820, 0, 35840, 0, 35860, 0, 35880, 0, 35900, 0, 35920, 0, 35940, 0, 35960, 0, 35980, 0, 36000, 0, 36020, 0, 36040, 0, 36060, 0, 36080, 0, 36100, 0, 36120, 0, 36140, 0, 36160, 0, 36180, 0, 36200, 0, 36220, 0, 36240, 0, 36260, 0, 36280, 0, 36300, 0, 36320, 0, 36340, 0, 36360, 0, 36380, 0, 36400, 0, 36420, 0, 36440, 0, 36460, 0, 36480, 0, 36500, 0, 36520, 0, 36540, 0, 36560, 0, 36580, 0, 36600, 0, 36620, 0, 36640, 0, 36660, 0, 36680, 0, 36700, 0, 36720, 0, 36740, 0, 36760, 0, 36780, 0, 36800, 0, 36820, 0, 36840, 0, 36860, 0, 36880, 0, 36900, 0, 36920, 0, 36940, 0, 36960, 0, 36980, 0, 37000, 0, 37020, 0, 37040, 0, 37060, 0, 37080, 0, 37100, 0, 37120, 0, 37140, 0, 37160, 0, 37180, 0, 37200, 0, 37220, 0, 37240, 0, 37260, 0, 37280, 0, 37300, 0, 37320, 0, 37340, 0, 37360, 0, 37380, 0, 37400, 0, 37420, 0, 37440, 0, 37460, 0, 37480, 0, 37500, 0, 37520, 0, 37540, 0, 37560, 0, 37580, 0, 37600, 0, 37620, 0, 37640, 0, 37660, 0, 37680, 0, 37700, 0, 37720, 0, 37740, 0, 37760, 0, 37780, 0, 37800, 0, 37820, 0, 37840, 0, 37860, 0, 37880, 0, 37900, 0, 37920, 0, 37940, 0, 37960, 0, 37980, 0, 38000, 0, 38020, 0, 38040, 0, 38060, 0, 38080, 0, 38100, 0, 38120, 0, 38140, 0, 38160, 0, 38180, 0, 38200, 0, 38220, 0, 38240, 0, 38260, 0, 38280, 0, 38300, 0, 38320, 0, 38340, 0, 38360, 0, 38380, 0, 38400, 0, 38420, 0, 38440, 0, 38460, 0, 38480, 0, 38500, 0, 38520, 0, 38540, 0, 38560, 0, 38580, 0, 38600, 0, 38620, 0, 38640, 0, 38660, 0, 38680, 0, 38700, 0, 38720, 0, 38740, 0, 38760, 0, 38780, 0, 38800, 0, 38820, 0, 38840, 0, 38860, 0, 38880, 0, 38900, 0, 38920, 0, 38940, 0, 38960, 0, 38980, 0, 39000, 0, 39020, 0, 39040, 0, 39060, 0, 39080, 0, 39100, 0, 39120, 0, 39140, 0, 39160, 0, 39180, 0, 39200, 0, 39220, 0, 39240, 0, 39260, 0, 39280, 0, 39300, 0, 39320, 0, 39340, 0, 39360, 0, 39380, 0, 39400, 0, 39420, 0, 39440, 0, 39460, 0, 39480, 0, 39500, 0, 39520, 0, 39540, 0, 39560, 0, 39580, 0, 39600, 0, 39620, 0, 39640, 0, 39660, 0, 39680, 0, 39700, 0, 39720, 0, 39740, 0, 39760, 0, 39780, 0, 39800, 0, 39820, 0, 39840, 0, 39860, 0, 39880, 0, 39900, 0, 39920, 0, 39940, 0, 39960, 0, 39980, 0, 39999, 0, 40000, 2000, 0, 2000)
uv = PackedVector2Array(0, 0, 80, 0, 160, 0, 240, 0, 320, 0, 400, 0, 480, 0, 560, 0, 640, 0, 720, 0, 800, 0, 880, 0, 960, 0, 1040, 0, 1120, 0, 1200, 0, 1280, 0, 1360, 0, 1440, 0, 1520, 0, 1600, 0, 1680, 0, 1760, 0, 1840, 0, 1920, 0, 2000, 0, 2080, 0, 2160, 0, 2240, 0, 2320, 0, 2400, 0, 2480, 0, 2560, 0, 2640, 0, 2720, 0, 2800, 0, 2880, 0, 2960, 0, 3040, 0, 3120, 0, 3200, 0, 3280, 0, 3360, 0, 3440, 0, 3520, 0, 3600, 0, 3680, 0, 3760, 0, 3840, 0, 3920, 0, 4000, 0, 4080, 0, 4160, 0, 4240, 0, 4320, 0, 4400, 0, 4480, 0, 4560, 0, 4640, 0, 4720, 0, 4800, 0, 4880, 0, 4960, 0, 5040, 0, 5120, 0, 5200, 0, 5280, 0, 5360, 0, 5440, 0, 5520, 0, 5600, 0, 5680, 0, 5760, 0, 5840, 0, 5920, 0, 6000, 0, 6080, 0, 6160, 0, 6240, 0, 6320, 0, 6400, 0, 6480, 0, 6560, 0, 6640, 0, 6720, 0, 6800, 0, 6880, 0, 6960, 0, 7040, 0, 7120, 0, 7200, 0, 7280, 0, 7360, 0, 7440, 0, 7520, 0, 7600, 0, 7680, 0, 7760, 0, 7840, 0, 7920, 0, 8000, 0, 8080, 0, 8160, 0, 8240, 0, 8320, 0, 8400, 0, 8480, 0, 8560, 0, 8640, 0, 8720, 0, 8800, 0, 8880, 0, 8960, 0, 9040, 0, 9120, 0, 9200, 0, 9280, 0, 9360, 0, 9440, 0, 9520, 0, 9600, 0, 9680, 0, 9760, 0, 9840, 0, 9920, 0, 10000, 0, 10080, 0, 10160, 0, 10240, 0, 10320, 0, 10400, 0, 10480, 0, 10560, 0, 10640, 0, 10720, 0, 10800, 0, 10880, 0, 10960, 0, 11040, 0, 11120, 0, 11200, 0, 11280, 0, 11360, 0, 11440, 0, 11520, 0, 11600, 0, 11680, 0, 11760, 0, 11840, 0, 11920, 0, 12000, 0, 12080, 0, 12160, 0, 12240, 0, 12320, 0, 12400, 0, 12480, 0, 12560, 0, 12640, 0, 12720, 0, 12800, 0, 12880, 0, 12960, 0, 13040, 0, 13120, 0, 13200, 0, 13280, 0, 13360, 0, 13440, 0, 13520, 0, 13600, 0, 13680, 0, 13760, 0, 13840, 0, 13920, 0, 14000, 0, 14080, 0, 14160, 0, 14240, 0, 14320, 0, 14400, 0, 14480, 0, 14560, 0, 14640, 0, 14720, 0, 14800, 0, 14880, 0, 14960, 0, 15040, 0, 15120, 0, 15200, 0, 15280, 0, 15360, 0, 15440, 0, 15520, 0, 15600, 0, 15680, 0, 15760, 0, 15840, 0, 15920, 0, 16000, 0, 16080, 0, 16160, 0, 16240, 0, 16320, 0, 16400, 0, 16480, 0, 16560, 0, 16640, 0, 16720, 0, 16800, 0, 16880, 0, 16960, 0, 17040, 0, 17120, 0, 17200, 0, 17280, 0, 17360, 0, 17440, 0, 17520, 0, 17600, 0, 17680, 0, 17760, 0, 17840, 0, 17920, 0, 18000, 0, 18080, 0, 18160, 0, 18240, 0, 18320, 0, 18400, 0, 18480, 0, 18560, 0, 18640, 0, 18720, 0, 18800, 0, 18880, 0, 18960, 0, 19040, 0, 19120, 0, 19200, 0, 19280, 0, 19360, 0, 19440, 0, 19520, 0, 19600, 0, 19680, 0, 19760, 0, 19840, 0, 19920, 0, 20000, 0, 20080, 0, 20160, 0, 20240, 0, 20320, 0, 20400, 0, 20480, 0, 20560, 0, 20640, 0, 20720, 0, 20800, 0, 20880, 0, 20960, 0, 21040, 0, 21120, 0, 21200, 0, 21280, 0, 21360, 0, 21440, 0, 21520, 0, 21600, 0, 21680, 0, 21760, 0, 21840, 0, 21920, 0, 22000, 0, 22080, 0, 22160, 0, 22240, 0, 22320, 0, 22400, 0, 22480, 0, 22560, 0, 22640, 0, 22720, 0, 22800, 0, 22880, 0, 22960, 0, 23040, 0, 23120, 0, 23200, 0, 23280, 0, 23360, 0, 23440, 0, 23520, 0, 23600, 0, 23680, 0, 23760, 0, 23840, 0, 23920, 0, 24000, 0, 24080, 0, 24160, 0, 24240, 0, 24320, 0, 24400, 0, 24480, 0, 24560, 0, 24640, 0, 24720, 0, 24800, 0, 24880, 0, 24960, 0, 25040, 0, 25120, 0, 25200, 0, 25280, 0, 25360, 0, 25440, 0, 25520, 0, 25600, 0, 25680, 0, 25760, 0, 25840, 0, 25920, 0, 26000, 0, 26080, 0, 26160, 0, 26240, 0, 26320, 0, 26400, 0, 26480, 0, 26560, 0, 26640, 0, 26720, 0, 26800, 0, 26880, 0, 26960, 0, 27040, 0, 27120, 0, 27200, 0, 27280, 0, 27360, 0, 27440, 0, 27520, 0, 27600, 0, 27680, 0, 27760, 0, 27840, 0, 27920, 0, 28000, 0, 28080, 0, 28160, 0, 28240, 0, 28320, 0, 28400, 0, 28480, 0, 28560, 0, 28640, 0, 28720, 0, 28800, 0, 28880, 0, 28960, 0, 29040, 0, 29120, 0, 29200, 0, 29280, 0, 29360, 0, 29440, 0, 29520, 0, 29600, 0, 29680, 0, 29760, 0, 29840, 0, 29920, 0, 30000, 0, 30080, 0, 30160, 0, 30240, 0, 30320, 0, 30400, 0, 30480, 0, 30560, 0, 30640, 0, 30720, 0, 30800, 0, 30880, 0, 30960, 0, 31040, 0, 31120, 0, 31200, 0, 31280, 0, 31360, 0, 31440, 0, 31520, 0, 31600, 0, 31680, 0, 31760, 0, 31840, 0, 31920, 0, 32000, 0, 32080, 0, 32160, 0, 32240, 0, 32320, 0, 32400, 0, 32480, 0, 32560, 0, 32640, 0, 32720, 0, 32800, 0, 32880, 0, 32960, 0, 33040, 0, 33120, 0, 33200, 0, 33280, 0, 33360, 0, 33440, 0, 33520, 0, 33600, 0, 33680, 0, 33760, 0, 33840, 0, 33920, 0, 34000, 0, 34080, 0, 34160, 0, 34240, 0, 34320, 0, 34400, 0, 34480, 0, 34560, 0, 34640, 0, 34720, 0, 34800, 0, 34880, 0, 34960, 0, 35040, 0, 35120, 0, 35200, 0, 35280, 0, 35360, 0, 35440, 0, 35520, 0, 35600, 0, 35680, 0, 35760, 0, 35840, 0, 35920, 0, 36000, 0, 36080, 0, 36160, 0, 36240, 0, 36320, 0, 36400, 0, 36480, 0, 36560, 0, 36640, 0, 36720, 0, 36800, 0, 36880, 0, 36960, 0, 37040, 0, 37120, 0, 37200, 0, 37280, 0, 37360, 0, 37440, 0, 37520, 0, 37600, 0, 37680, 0, 37760, 0, 37840, 0, 37920, 0, 38000, 0, 38080, 0, 38160, 0, 38240, 0, 38320, 0, 38400, 0, 38480, 0, 38560, 0, 38640, 0, 38720, 0, 38800, 0, 38880, 0, 38960, 0, 39040, 0, 39120, 0, 39200, 0, 39280, 0, 39360, 0, 39440, 0, 39520, 0, 39600, 0, 39680, 0, 39760, 0, 39840, 0, 39920, 0, 40000, 0, 40080, 0, 40160, 0, 40240, 0, 40320, 0, 40400, 0, 40480, 0, 40560, 0, 40640, 0, 40720, 0, 40800, 0, 40880, 0, 40960, 0, 41040, 0, 41120, 0, 41200, 0, 41280, 0, 41360, 0, 41440, 0, 41520, 0, 41600, 0, 41680, 0, 41760, 0, 41840, 0, 41920, 0, 42000, 0, 42080, 0, 42160, 0, 42240, 0, 42320, 0, 42400, 0, 42480, 0, 42560, 0, 42640, 0, 42720, 0, 42800, 0, 42880, 0, 42960, 0, 43040, 0, 43120, 0, 43200, 0, 43280, 0, 43360, 0, 43440, 0, 43520, 0, 43600, 0, 43680, 0, 43760, 0, 43840, 0, 43920, 0, 44000, 0, 44080, 0, 44160, 0, 44240, 0, 44320, 0, 44400, 0, 44480, 0, 44560, 0, 44640, 0, 44720, 0, 44800, 0, 44880, 0, 44960, 0, 45040, 0, 45120, 0, 45200, 0, 45280, 0, 45360, 0, 45440, 0, 45520, 0, 45600, 0, 45680, 0, 45760, 0, 45840, 0, 45920, 0, 46000, 0, 46080, 0, 46160, 0, 46240, 0, 46320, 0, 46400, 0, 46480, 0, 46560, 0, 46640, 0, 46720, 0, 46800, 0, 46880, 0, 46960, 0, 47040, 0, 47120, 0, 47200, 0, 47280, 0, 47360, 0, 47440, 0, 47520, 0, 47600, 0, 47680, 0, 47760, 0, 47840, 0, 47920, 0, 48000, 0, 48080, 0, 48160, 0, 48240, 0, 48320, 0, 48400, 0, 48480, 0, 48560, 0, 48640, 0, 48720, 0, 48800, 0, 48880, 0, 48960, 0, 49040, 0, 49120, 0, 49200, 0, 49280, 0, 49360, 0, 49440, 0, 49520, 0, 49600, 0, 49680, 0, 49760, 0, 49840, 0, 49920, 0, 50000, 0, 50080, 0, 50160, 0, 50240, 0, 50320, 0, 50400, 0, 50480, 0, 50560, 0, 50640, 0, 50720, 0, 50800, 0, 50880, 0, 50960, 0, 51040, 0, 51120, 0, 51200, 0, 51280, 0, 51360, 0, 51440, 0, 51520, 0, 51600, 0, 51680, 0, 51760, 0, 51840, 0, 51920, 0, 52000, 0, 52080, 0, 52160, 0, 52240, 0, 52320, 0, 52400, 0, 52480, 0, 52560, 0, 52640, 0, 52720, 0, 52800, 0, 52880, 0, 52960, 0, 53040, 0, 53120, 0, 53200, 0, 53280, 0, 53360, 0, 53440, 0, 53520, 0, 53600, 0, 53680, 0, 53760, 0, 53840, 0, 53920, 0, 54000, 0, 54080, 0, 54160, 0, 54240, 0, 54320, 0, 54400, 0, 54480, 0, 54560, 0, 54640, 0, 54720, 0, 54800, 0, 54880, 0, 54960, 0, 55040, 0, 55120, 0, 55200, 0, 55280, 0, 55360, 0, 55440, 0, 55520, 0, 55600, 0, 55680, 0, 55760, 0, 55840, 0, 55920, 0, 56000, 0, 56080, 0, 56160, 0, 56240, 0, 56320, 0, 56400, 0, 56480, 0, 56560, 0, 56640, 0, 56720, 0, 56800, 0, 56880, 0, 56960, 0, 57040, 0, 57120, 0, 57200, 0, 57280, 0, 57360, 0, 57440, 0, 57520, 0, 57600, 0, 57680, 0, 57760, 0, 57840, 0, 57920, 0, 58000, 0, 58080, 0, 58160, 0, 58240, 0, 58320, 0, 58400, 0, 58480, 0, 58560, 0, 58640, 0, 58720, 0, 58800, 0, 58880, 0, 58960, 0, 59040, 0, 59120, 0, 59200, 0, 59280, 0, 59360, 0, 59440, 0, 59520, 0, 59600, 0, 59680, 0, 59760, 0, 59840, 0, 59920, 0, 60000, 0, 60080, 0, 60160, 0, 60240, 0, 60320, 0, 60400, 0, 60480, 0, 60560, 0, 60640, 0, 60720, 0, 60800, 0, 60880, 0, 60960, 0, 61040, 0, 61120, 0, 61200, 0, 61280, 0, 61360, 0, 61440, 0, 61520, 0, 61600, 0, 61680, 0, 61760, 0, 61840, 0, 61920, 0, 62000, 0, 62080, 0, 62160, 0, 62240, 0, 62320, 0, 62400, 0, 62480, 0, 62560, 0, 62640, 0, 62720, 0, 62800, 0, 62880, 0, 62960, 0, 63040, 0, 63120, 0, 63200, 0, 63280, 0, 63360, 0, 63440, 0, 63520, 0, 63600, 0, 63680, 0, 63760, 0, 63840, 0, 63920, 0, 64000, 0, 64080, 0, 64160, 0, 64240, 0, 64320, 0, 64400, 0, 64480, 0, 64560, 0, 64640, 0, 64720, 0, 64800, 0, 64880, 0, 64960, 0, 65040, 0, 65120, 0, 65200, 0, 65280, 0, 65360, 0, 65440, 0, 65520, 0, 65600, 0, 65680, 0, 65760, 0, 65840, 0, 65920, 0, 66000, 0, 66080, 0, 66160, 0, 66240, 0, 66320, 0, 66400, 0, 66480, 0, 66560, 0, 66640, 0, 66720, 0, 66800, 0, 66880, 0, 66960, 0, 67040, 0, 67120, 0, 67200, 0, 67280, 0, 67360, 0, 67440, 0, 67520, 0, 67600, 0, 67680, 0, 67760, 0, 67840, 0, 67920, 0, 68000, 0, 68080, 0, 68160, 0, 68240, 0, 68320, 0, 68400, 0, 68480, 0, 68560, 0, 68640, 0, 68720, 0, 68800, 0, 68880, 0, 68960, 0, 69040, 0, 69120, 0, 69200, 0, 69280, 0, 69360, 0, 69440, 0, 69520, 0, 69600, 0, 69680, 0, 69760, 0, 69840, 0, 69920, 0, 70000, 0, 70080, 0, 70160, 0, 70240, 0, 70320, 0, 70400, 0, 70480, 0, 70560, 0, 70640, 0, 70720, 0, 70800, 0, 70880, 0, 70960, 0, 71040, 0, 71120, 0, 71200, 0, 71280, 0, 71360, 0, 71440, 0, 71520, 0, 71600, 0, 71680, 0, 71760, 0, 71840, 0, 71920, 0, 72000, 0, 72080, 0, 72160, 0, 72240, 0, 72320, 0, 72400, 0, 72480, 0, 72560, 0, 72640, 0, 72720, 0, 72800, 0, 72880, 0, 72960, 0, 73040, 0, 73120, 0, 73200, 0, 73280, 0, 73360, 0, 73440, 0, 73520, 0, 73600, 0, 73680, 0, 73760, 0, 73840, 0, 73920, 0, 74000, 0, 74080, 0, 74160, 0, 74240, 0, 74320, 0, 74400, 0, 74480, 0, 74560, 0, 74640, 0, 74720, 0, 74800, 0, 74880, 0, 74960, 0, 75040, 0, 75120, 0, 75200, 0, 75280, 0, 75360, 0, 75440, 0, 75520, 0, 75600, 0, 75680, 0, 75760, 0, 75840, 0, 75920, 0, 76000, 0, 76080, 0, 76160, 0, 76240, 0, 76320, 0, 76400, 0, 76480, 0, 76560, 0, 76640, 0, 76720, 0, 76800, 0, 76880, 0, 76960, 0, 77040, 0, 77120, 0, 77200, 0, 77280, 0, 77360, 0, 77440, 0, 77520, 0, 77600, 0, 77680, 0, 77760, 0, 77840, 0, 77920, 0, 78000, 0, 78080, 0, 78160, 0, 78240, 0, 78320, 0, 78400, 0, 78480, 0, 78560, 0, 78640, 0, 78720, 0, 78800, 0, 78880, 0, 78960, 0, 79040, 0, 79120, 0, 79200, 0, 79280, 0, 79360, 0, 79440, 0, 79520, 0, 79600, 0, 79680, 0, 79760, 0, 79840, 0, 79920, 0, 80000, 0, 80080, 0, 80160, 0, 80240, 0, 80320, 0, 80400, 0, 80480, 0, 80560, 0, 80640, 0, 80720, 0, 80800, 0, 80880, 0, 80960, 0, 81040, 0, 81120, 0, 81200, 0, 81280, 0, 81360, 0, 81440, 0, 81520, 0, 81600, 0, 81680, 0, 81760, 0, 81840, 0, 81920, 0, 82000, 0, 82080, 0, 82160, 0, 82240, 0, 82320, 0, 82400, 0, 82480, 0, 82560, 0, 82640, 0, 82720, 0, 82800, 0, 82880, 0, 82960, 0, 83040, 0, 83120, 0, 83200, 0, 83280, 0, 83360, 0, 83440, 0, 83520, 0, 83600, 0, 83680, 0, 83760, 0, 83840, 0, 83920, 0, 84000, 0, 84080, 0, 84160, 0, 84240, 0, 84320, 0, 84400, 0, 84480, 0, 84560, 0, 84640, 0, 84720, 0, 84800, 0, 84880, 0, 84960, 0, 85040, 0, 85120, 0, 85200, 0, 85280, 0, 85360, 0, 85440, 0, 85520, 0, 85600, 0, 85680, 0, 85760, 0, 85840, 0, 85920, 0, 86000, 0, 86080, 0, 86160, 0, 86240, 0, 86320, 0, 86400, 0, 86480, 0, 86560, 0, 86640, 0, 86720, 0, 86800, 0, 86880, 0, 86960, 0, 87040, 0, 87120, 0, 87200, 0, 87280, 0, 87360, 0, 87440, 0, 87520, 0, 87600, 0, 87680, 0, 87760, 0, 87840, 0, 87920, 0, 88000, 0, 88080, 0, 88160, 0, 88240, 0, 88320, 0, 88400, 0, 88480, 0, 88560, 0, 88640, 0, 88720, 0, 88800, 0, 88880, 0, 88960, 0, 89040, 0, 89120, 0, 89200, 0, 89280, 0, 89360, 0, 89440, 0, 89520, 0, 89600, 0, 89680, 0, 89760, 0, 89840, 0, 89920, 0, 90000, 0, 90080, 0, 90160, 0, 90240, 0, 90320, 0, 90400, 0, 90480, 0, 90560, 0, 90640, 0, 90720, 0, 90800, 0, 90880, 0, 90960, 0, 91040, 0, 91120, 0, 91200, 0, 91280, 0, 91360, 0, 91440, 0, 91520, 0, 91600, 0, 91680, 0, 91760, 0, 91840, 0, 91920, 0, 92000, 0, 92080, 0, 92160, 0, 92240, 0, 92320, 0, 92400, 0, 92480, 0, 92560, 0, 92640, 0, 92720, 0, 92800, 0, 92880, 0, 92960, 0, 93040, 0, 93120, 0, 93200, 0, 93280, 0, 93360, 0, 93440, 0, 93520, 0, 93600, 0, 93680, 0, 93760, 0, 93840, 0, 93920, 0, 94000, 0, 94080, 0, 94160, 0, 94240, 0, 94320, 0, 94400, 0, 94480, 0, 94560, 0, 94640, 0, 94720, 0, 94800, 0, 94880, 0, 94960, 0, 95040, 0, 95120, 0, 95200, 0, 95280, 0, 95360, 0, 95440, 0, 95520, 0, 95600, 0, 95680, 0, 95760, 0, 95840, 0, 95920, 0, 96000, 0, 96080, 0, 96160, 0, 96240, 0, 96320, 0, 96400, 0, 96480, 0, 96560, 0, 96640, 0, 96720, 0, 96800, 0, 96880, 0, 96960, 0, 97040, 0, 97120, 0, 97200, 0, 97280, 0, 97360, 0, 97440, 0, 97520, 0, 97600, 0, 97680, 0, 97760, 0, 97840, 0, 97920, 0, 98000, 0, 98080, 0, 98160, 0, 98240, 0, 98320, 0, 98400, 0, 98480, 0, 98560, 0, 98640, 0, 98720, 0, 98800, 0, 98880, 0, 98960, 0, 99040, 0, 99120, 0, 99200, 0, 99280, 0, 99360, 0, 99440, 0, 99520, 0, 99600, 0, 99680, 0, 99760, 0, 99840, 0, 99920, 0, 100000, 0, 100080, 0, 100160, 0, 100240, 0, 100320, 0, 100400, 0, 100480, 0, 100560, 0, 100640, 0, 100720, 0, 100800, 0, 100880, 0, 100960, 0, 101040, 0, 101120, 0, 101200, 0, 101280, 0, 101360, 0, 101440, 0, 101520, 0, 101600, 0, 101680, 0, 101760, 0, 101840, 0, 101920, 0, 102000, 0, 102080, 0, 102160, 0, 102240, 0, 102320, 0, 102400, 0, 102480, 0, 102560, 0, 102640, 0, 102720, 0, 102800, 0, 102880, 0, 102960, 0, 103040, 0, 103120, 0, 103200, 0, 103280, 0, 103360, 0, 103440, 0, 103520, 0, 103600, 0, 103680, 0, 103760, 0, 103840, 0, 103920, 0, 104000, 0, 104080, 0, 104160, 0, 104240, 0, 104320, 0, 104400, 0, 104480, 0, 104560, 0, 104640, 0, 104720, 0, 104800, 0, 104880, 0, 104960, 0, 105040, 0, 105120, 0, 105200, 0, 105280, 0, 105360, 0, 105440, 0, 105520, 0, 105600, 0, 105680, 0, 105760, 0, 105840, 0, 105920, 0, 106000, 0, 106080, 0, 106160, 0, 106240, 0, 106320, 0, 106400, 0, 106480, 0, 106560, 0, 106640, 0, 106720, 0, 106800, 0, 106880, 0, 106960, 0, 107040, 0, 107120, 0, 107200, 0, 107280, 0, 107360, 0, 107440, 0, 107520, 0, 107600, 0, 107680, 0, 107760, 0, 107840, 0, 107920, 0, 108000, 0, 108080, 0, 108160, 0, 108240, 0, 108320, 0, 108400, 0, 108480, 0, 108560, 0, 108640, 0, 108720, 0, 108800, 0, 108880, 0, 108960, 0, 109040, 0, 109120, 0, 109200, 0, 109280, 0, 109360, 0, 109440, 0, 109520, 0, 109600, 0, 109680, 0, 109760, 0, 109840, 0, 109920, 0, 110000, 0, 110080, 0, 110160, 0, 110240, 0, 110320, 0, 110400, 0, 110480, 0, 110560, 0, 110640, 0, 110720, 0, 110800, 0, 110880, 0, 110960, 0, 111040, 0, 111120, 0, 111200, 0, 111280, 0, 111360, 0, 111440, 0, 111520, 0, 111600, 0, 111680, 0, 111760, 0, 111840, 0, 111920, 0, 112000, 0, 112080, 0, 112160, 0, 112240, 0, 112320, 0, 112400, 0, 112480, 0, 112560, 0, 112640, 0, 112720, 0, 112800, 0, 112880, 0, 112960, 0, 113040, 0, 113120, 0, 113200, 0, 113280, 0, 113360, 0, 113440, 0, 113520, 0, 113600, 0, 113680, 0, 113760, 0, 113840, 0, 113920, 0, 114000, 0, 114080, 0, 114160, 0, 114240, 0, 114320, 0, 114400, 0, 114480, 0, 114560, 0, 114640, 0, 114720, 0, 114800, 0, 114880, 0, 114960, 0, 115040, 0, 115120, 0, 115200, 0, 115280, 0, 115360, 0, 115440, 0, 115520, 0, 115600, 0, 115680, 0, 115760, 0, 115840, 0, 115920, 0, 116000, 0, 116080, 0, 116160, 0, 116240, 0, 116320, 0, 116400, 0, 116480, 0, 116560, 0, 116640, 0, 116720, 0, 116800, 0, 116880, 0, 116960, 0, 117040, 0, 117120, 0, 117200, 0, 117280, 0, 117360, 0, 117440, 0, 117520, 0, 117600, 0, 117680, 0, 117760, 0, 117840, 0, 117920, 0, 118000, 0, 118080, 0, 118160, 0, 118240, 0, 118320, 0, 118400, 0, 118480, 0, 118560, 0, 118640, 0, 118720, 0, 118800, 0, 118880, 0, 118960, 0, 119040, 0, 119120, 0, 119200, 0, 119280, 0, 119360, 0, 119440, 0, 119520, 0, 119600, 0, 119680, 0, 119760, 0, 119840, 0, 119920, 0, 120000, 0, 120080, 0, 120160, 0, 120240, 0, 120320, 0, 120400, 0, 120480, 0, 120560, 0, 120640, 0, 120720, 0, 120800, 0, 120880, 0, 120960, 0, 121040, 0, 121120, 0, 121200, 0, 121280, 0, 121360, 0, 121440, 0, 121520, 0, 121600, 0, 121680, 0, 121760, 0, 121840, 0, 121920, 0, 122000, 0, 122080, 0, 122160, 0, 122240, 0, 122320, 0, 122400, 0, 122480, 0, 122560, 0, 122640, 0, 122720, 0, 122800, 0, 122880, 0, 122960, 0, 123040, 0, 123120, 0, 123200, 0, 123280, 0, 123360, 0, 123440, 0, 123520, 0, 123600, 0, 123680, 0, 123760, 0, 123840, 0, 123920, 0, 124000, 0, 124080, 0, 124160, 0, 124240, 0, 124320, 0, 124400, 0, 124480, 0, 124560, 0, 124640, 0, 124720, 0, 124800, 0, 124880, 0, 124960, 0, 125040, 0, 125120, 0, 125200, 0, 125280, 0, 125360, 0, 125440, 0, 125520, 0, 125600, 0, 125680, 0, 125760, 0, 125840, 0, 125920, 0, 126000, 0, 126080, 0, 126160, 0, 126240, 0, 126320, 0, 126400, 0, 126480, 0, 126560, 0, 126640, 0, 126720, 0, 126800, 0, 126880, 0, 126960, 0, 127040, 0, 127120, 0, 127200, 0, 127280, 0, 127360, 0, 127440, 0, 127520, 0, 127600, 0, 127680, 0, 127760, 0, 127840, 0, 127920, 0, 128000, 0, 128080, 0, 128160, 0, 128240, 0, 128320, 0, 128400, 0, 128480, 0, 128560, 0, 128640, 0, 128720, 0, 128800, 0, 128880, 0, 128960, 0, 129040, 0, 129120, 0, 129200, 0, 129280, 0, 129360, 0, 129440, 0, 129520, 0, 129600, 0, 129680, 0, 129760, 0, 129840, 0, 129920, 0, 130000, 0, 130080, 0, 130160, 0, 130240, 0, 130320, 0, 130400, 0, 130480, 0, 130560, 0, 130640, 0, 130720, 0, 130800, 0, 130880, 0, 130960, 0, 131040, 0, 131120, 0, 131200, 0, 131280, 0, 131360, 0, 131440, 0, 131520, 0, 131600, 0, 131680, 0, 131760, 0, 131840, 0, 131920, 0, 132000, 0, 132080, 0, 132160, 0, 132240, 0, 132320, 0, 132400, 0, 132480, 0, 132560, 0, 132640, 0, 132720, 0, 132800, 0, 132880, 0, 132960, 0, 133040, 0, 133120, 0, 133200, 0, 133280, 0, 133360, 0, 133440, 0, 133520, 0, 133600, 0, 133680, 0, 133760, 0, 133840, 0, 133920, 0, 134000, 0, 134080, 0, 134160, 0, 134240, 0, 134320, 0, 134400, 0, 134480, 0, 134560, 0, 134640, 0, 134720, 0, 134800, 0, 134880, 0, 134960, 0, 135040, 0, 135120, 0, 135200, 0, 135280, 0, 135360, 0, 135440, 0, 135520, 0, 135600, 0, 135680, 0, 135760, 0, 135840, 0, 135920, 0, 136000, 0, 136080, 0, 136160, 0, 136240, 0, 136320, 0, 136400, 0, 136480, 0, 136560, 0, 136640, 0, 136720, 0, 136800, 0, 136880, 0, 136960, 0, 137040, 0, 137120, 0, 137200, 0, 137280, 0, 137360, 0, 137440, 0, 137520, 0, 137600, 0, 137680, 0, 137760, 0, 137840, 0, 137920, 0, 138000, 0, 138080, 0, 138160, 0, 138240, 0, 138320, 0, 138400, 0, 138480, 0, 138560, 0, 138640, 0, 138720, 0, 138800, 0, 138880, 0, 138960, 0, 139040, 0, 139120, 0, 139200, 0, 139280, 0, 139360, 0, 139440, 0, 139520, 0, 139600, 0, 139680, 0, 139760, 0, 139840, 0, 139920, 0, 140000, 0, 140080, 0, 140160, 0, 140240, 0, 140320, 0, 140400, 0, 140480, 0, 140560, 0, 140640, 0, 140720, 0, 140800, 0, 140880, 0, 140960, 0, 141040, 0, 141120, 0, 141200, 0, 141280, 0, 141360, 0, 141440, 0, 141520, 0, 141600, 0, 141680, 0, 141760, 0, 141840, 0, 141920, 0, 142000, 0, 142080, 0, 142160, 0, 142240, 0, 142320, 0, 142400, 0, 142480, 0, 142560, 0, 142640, 0, 142720, 0, 142800, 0, 142880, 0, 142960, 0, 143040, 0, 143120, 0, 143200, 0, 143280, 0, 143360, 0, 143440, 0, 143520, 0, 143600, 0, 143680, 0, 143760, 0, 143840, 0, 143920, 0, 144000, 0, 144080, 0, 144160, 0, 144240, 0, 144320, 0, 144400, 0, 144480, 0, 144560, 0, 144640, 0, 144720, 0, 144800, 0, 144880, 0, 144960, 0, 145040, 0, 145120, 0, 145200, 0, 145280, 0, 145360, 0, 145440, 0, 145520, 0, 145600, 0, 145680, 0, 145760, 0, 145840, 0, 145920, 0, 146000, 0, 146080, 0, 146160, 0, 146240, 0, 146320, 0, 146400, 0, 146480, 0, 146560, 0, 146640, 0, 146720, 0, 146800, 0, 146880, 0, 146960, 0, 147040, 0, 147120, 0, 147200, 0, 147280, 0, 147360, 0, 147440, 0, 147520, 0, 147600, 0, 147680, 0, 147760, 0, 147840, 0, 147920, 0, 148000, 0, 148080, 0, 148160, 0, 148240, 0, 148320, 0, 148400, 0, 148480, 0, 148560, 0, 148640, 0, 148720, 0, 148800, 0, 148880, 0, 148960, 0, 149040, 0, 149120, 0, 149200, 0, 149280, 0, 149360, 0, 149440, 0, 149520, 0, 149600, 0, 149680, 0, 149760, 0, 149840, 0, 149920, 0, 150000, 0, 150080, 0, 150160, 0, 150240, 0, 150320, 0, 150400, 0, 150480, 0, 150560, 0, 150640, 0, 150720, 0, 150800, 0, 150880, 0, 150960, 0, 151040, 0, 151120, 0, 151200, 0, 151280, 0, 151360, 0, 151440, 0, 151520, 0, 151600, 0, 151680, 0, 151760, 0, 151840, 0, 151920, 0, 152000, 0, 152080, 0, 152160, 0, 152240, 0, 152320, 0, 152400, 0, 152480, 0, 152560, 0, 152640, 0, 152720, 0, 152800, 0, 152880, 0, 152960, 0, 153040, 0, 153120, 0, 153200, 0, 153280, 0, 153360, 0, 153440, 0, 153520, 0, 153600, 0, 153680, 0, 153760, 0, 153840, 0, 153920, 0, 154000, 0, 154080, 0, 154160, 0, 154240, 0, 154320, 0, 154400, 0, 154480, 0, 154560, 0, 154640, 0, 154720, 0, 154800, 0, 154880, 0, 154960, 0, 155040, 0, 155120, 0, 155200, 0, 155280, 0, 155360, 0, 155440, 0, 155520, 0, 155600, 0, 155680, 0, 155760, 0, 155840, 0, 155920, 0, 156000, 0, 156080, 0, 156160, 0, 156240, 0, 156320, 0, 156400, 0, 156480, 0, 156560, 0, 156640, 0, 156720, 0, 156800, 0, 156880, 0, 156960, 0, 157040, 0, 157120, 0, 157200, 0, 157280, 0, 157360, 0, 157440, 0, 157520, 0, 157600, 0, 157680, 0, 157760, 0, 157840, 0, 157920, 0, 158000, 0, 158080, 0, 158160, 0, 158240, 0, 158320, 0, 158400, 0, 158480, 0, 158560, 0, 158640, 0, 158720, 0, 158800, 0, 158880, 0, 158960, 0, 159040, 0, 159120, 0, 159200, 0, 159280, 0, 159360, 0, 159440, 0, 159520, 0, 159600, 0, 159680, 0, 159760, 0, 159840, 0, 159920, 0, 159996, 0, 160000, 8000, 0, 8000)
script = ExtResource("2_xhucn")

[node name="BottomLane" type="Node2D" parent="." unique_id=204736888]
y_sort_enabled = true
position = Vector2(0, 830)

[node name="DestructibleGround" type="Polygon2D" parent="BottomLane" unique_id=113000427]
z_index = -5
texture_repeat = 2
color = Color(1, 1, 1, 0)
texture = ExtResource("4_k0gw0")
polygon = PackedVector2Array(0, 0, 20, 0, 40, 0, 60, 0, 80, 0, 100, 0, 120, 0, 140, 0, 160, 0, 180, 0, 200, 0, 220, 0, 240, 0, 260, 0, 280, 0, 300, 0, 320, 0, 340, 0, 360, 0, 380, 0, 400, 0, 420, 0, 440, 0, 460, 0, 480, 0, 500, 0, 520, 0, 540, 0, 560, 0, 580, 0, 600, 0, 620, 0, 640, 0, 660, 0, 680, 0, 700, 0, 720, 0, 740, 0, 760, 0, 780, 0, 800, 0, 820, 0, 840, 0, 860, 0, 880, 0, 900, 0, 920, 0, 940, 0, 960, 0, 980, 0, 1000, 0, 1020, 0, 1040, 0, 1060, 0, 1080, 0, 1100, 0, 1120, 0, 1140, 0, 1160, 0, 1180, 0, 1200, 0, 1220, 0, 1240, 0, 1260, 0, 1280, 0, 1300, 0, 1320, 0, 1340, 0, 1360, 0, 1380, 0, 1400, 0, 1420, 0, 1440, 0, 1460, 0, 1480, 0, 1500, 0, 1520, 0, 1540, 0, 1560, 0, 1580, 0, 1600, 0, 1620, 0, 1640, 0, 1660, 0, 1680, 0, 1700, 0, 1720, 0, 1740, 0, 1760, 0, 1780, 0, 1800, 0, 1820, 0, 1840, 0, 1860, 0, 1880, 0, 1900, 0, 1920, 0, 1940, 0, 1960, 0, 1980, 0, 2000, 0, 2020, 0, 2040, 0, 2060, 0, 2080, 0, 2100, 0, 2120, 0, 2140, 0, 2160, 0, 2180, 0, 2200, 0, 2220, 0, 2240, 0, 2260, 0, 2280, 0, 2300, 0, 2320, 0, 2340, 0, 2360, 0, 2380, 0, 2400, 0, 2420, 0, 2440, 0, 2460, 0, 2480, 0, 2500, 0, 2520, 0, 2540, 0, 2560, 0, 2580, 0, 2600, 0, 2620, 0, 2640, 0, 2660, 0, 2680, 0, 2700, 0, 2720, 0, 2740, 0, 2760, 0, 2780, 0, 2800, 0, 2820, 0, 2840, 0, 2860, 0, 2880, 0, 2900, 0, 2920, 0, 2940, 0, 2960, 0, 2980, 0, 3000, 0, 3020, 0, 3040, 0, 3060, 0, 3080, 0, 3100, 0, 3120, 0, 3140, 0, 3160, 0, 3180, 0, 3200, 0, 3220, 0, 3240, 0, 3260, 0, 3280, 0, 3300, 0, 3320, 0, 3340, 0, 3360, 0, 3380, 0, 3400, 0, 3420, 0, 3440, 0, 3460, 0, 3480, 0, 3500, 0, 3520, 0, 3540, 0, 3560, 0, 3580, 0, 3600, 0, 3620, 0, 3640, 0, 3660, 0, 3680, 0, 3700, 0, 3720, 0, 3740, 0, 3760, 0, 3780, 0, 3800, 0, 3820, 0, 3840, 0, 3860, 0, 3880, 0, 3900, 0, 3920, 0, 3940, 0, 3960, 0, 3980, 0, 4000, 0, 4020, 0, 4040, 0, 4060, 0, 4080, 0, 4100, 0, 4120, 0, 4140, 0, 4160, 0, 4180, 0, 4200, 0, 4220, 0, 4240, 0, 4260, 0, 4280, 0, 4300, 0, 4320, 0, 4340, 0, 4360, 0, 4380, 0, 4400, 0, 4420, 0, 4440, 0, 4460, 0, 4480, 0, 4500, 0, 4520, 0, 4540, 0, 4560, 0, 4580, 0, 4600, 0, 4620, 0, 4640, 0, 4660, 0, 4680, 0, 4700, 0, 4720, 0, 4740, 0, 4760, 0, 4780, 0, 4800, 0, 4820, 0, 4840, 0, 4860, 0, 4880, 0, 4900, 0, 4920, 0, 4940, 0, 4960, 0, 4980, 0, 5000, 0, 5020, 0, 5040, 0, 5060, 0, 5080, 0, 5100, 0, 5120, 0, 5140, 0, 5160, 0, 5180, 0, 5200, 0, 5220, 0, 5240, 0, 5260, 0, 5280, 0, 5300, 0, 5320, 0, 5340, 0, 5360, 0, 5380, 0, 5400, 0, 5420, 0, 5440, 0, 5460, 0, 5480, 0, 5500, 0, 5520, 0, 5540, 0, 5560, 0, 5580, 0, 5600, 0, 5620, 0, 5640, 0, 5660, 0, 5680, 0, 5700, 0, 5720, 0, 5740, 0, 5760, 0, 5780, 0, 5800, 0, 5820, 0, 5840, 0, 5860, 0, 5880, 0, 5900, 0, 5920, 0, 5940, 0, 5960, 0, 5980, 0, 6000, 0, 6020, 0, 6040, 0, 6060, 0, 6080, 0, 6100, 0, 6120, 0, 6140, 0, 6160, 0, 6180, 0, 6200, 0, 6220, 0, 6240, 0, 6260, 0, 6280, 0, 6300, 0, 6320, 0, 6340, 0, 6360, 0, 6380, 0, 6400, 0, 6420, 0, 6440, 0, 6460, 0, 6480, 0, 6500, 0, 6520, 0, 6540, 0, 6560, 0, 6580, 0, 6600, 0, 6620, 0, 6640, 0, 6660, 0, 6680, 0, 6700, 0, 6720, 0, 6740, 0, 6760, 0, 6780, 0, 6800, 0, 6820, 0, 6840, 0, 6860, 0, 6880, 0, 6900, 0, 6920, 0, 6940, 0, 6960, 0, 6980, 0, 7000, 0, 7020, 0, 7040, 0, 7060, 0, 7080, 0, 7100, 0, 7120, 0, 7140, 0, 7160, 0, 7180, 0, 7200, 0, 7220, 0, 7240, 0, 7260, 0, 7280, 0, 7300, 0, 7320, 0, 7340, 0, 7360, 0, 7380, 0, 7400, 0, 7420, 0, 7440, 0, 7460, 0, 7480, 0, 7500, 0, 7520, 0, 7540, 0, 7560, 0, 7580, 0, 7600, 0, 7620, 0, 7640, 0, 7660, 0, 7680, 0, 7700, 0, 7720, 0, 7740, 0, 7760, 0, 7780, 0, 7800, 0, 7820, 0, 7840, 0, 7860, 0, 7880, 0, 7900, 0, 7920, 0, 7940, 0, 7960, 0, 7980, 0, 8000, 0, 8020, 0, 8040, 0, 8060, 0, 8080, 0, 8100, 0, 8120, 0, 8140, 0, 8160, 0, 8180, 0, 8200, 0, 8220, 0, 8240, 0, 8260, 0, 8280, 0, 8300, 0, 8320, 0, 8340, 0, 8360, 0, 8380, 0, 8400, 0, 8420, 0, 8440, 0, 8460, 0, 8480, 0, 8500, 0, 8520, 0, 8540, 0, 8560, 0, 8580, 0, 8600, 0, 8620, 0, 8640, 0, 8660, 0, 8680, 0, 8700, 0, 8720, 0, 8740, 0, 8760, 0, 8780, 0, 8800, 0, 8820, 0, 8840, 0, 8860, 0, 8880, 0, 8900, 0, 8920, 0, 8940, 0, 8960, 0, 8980, 0, 9000, 0, 9020, 0, 9040, 0, 9060, 0, 9080, 0, 9100, 0, 9120, 0, 9140, 0, 9160, 0, 9180, 0, 9200, 0, 9220, 0, 9240, 0, 9260, 0, 9280, 0, 9300, 0, 9320, 0, 9340, 0, 9360, 0, 9380, 0, 9400, 0, 9420, 0, 9440, 0, 9460, 0, 9480, 0, 9500, 0, 9520, 0, 9540, 0, 9560, 0, 9580, 0, 9600, 0, 9620, 0, 9640, 0, 9660, 0, 9680, 0, 9700, 0, 9720, 0, 9740, 0, 9760, 0, 9780, 0, 9800, 0, 9820, 0, 9840, 0, 9860, 0, 9880, 0, 9900, 0, 9920, 0, 9940, 0, 9960, 0, 9980, 0, 10000, 0, 10020, 0, 10040, 0, 10060, 0, 10080, 0, 10100, 0, 10120, 0, 10140, 0, 10160, 0, 10180, 0, 10200, 0, 10220, 0, 10240, 0, 10260, 0, 10280, 0, 10300, 0, 10320, 0, 10340, 0, 10360, 0, 10380, 0, 10400, 0, 10420, 0, 10440, 0, 10460, 0, 10480, 0, 10500, 0, 10520, 0, 10540, 0, 10560, 0, 10580, 0, 10600, 0, 10620, 0, 10640, 0, 10660, 0, 10680, 0, 10700, 0, 10720, 0, 10740, 0, 10760, 0, 10780, 0, 10800, 0, 10820, 0, 10840, 0, 10860, 0, 10880, 0, 10900, 0, 10920, 0, 10940, 0, 10960, 0, 10980, 0, 11000, 0, 11020, 0, 11040, 0, 11060, 0, 11080, 0, 11100, 0, 11120, 0, 11140, 0, 11160, 0, 11180, 0, 11200, 0, 11220, 0, 11240, 0, 11260, 0, 11280, 0, 11300, 0, 11320, 0, 11340, 0, 11360, 0, 11380, 0, 11400, 0, 11420, 0, 11440, 0, 11460, 0, 11480, 0, 11500, 0, 11520, 0, 11540, 0, 11560, 0, 11580, 0, 11600, 0, 11620, 0, 11640, 0, 11660, 0, 11680, 0, 11700, 0, 11720, 0, 11740, 0, 11760, 0, 11780, 0, 11800, 0, 11820, 0, 11840, 0, 11860, 0, 11880, 0, 11900, 0, 11920, 0, 11940, 0, 11960, 0, 11980, 0, 12000, 0, 12020, 0, 12040, 0, 12060, 0, 12080, 0, 12100, 0, 12120, 0, 12140, 0, 12160, 0, 12180, 0, 12200, 0, 12220, 0, 12240, 0, 12260, 0, 12280, 0, 12300, 0, 12320, 0, 12340, 0, 12360, 0, 12380, 0, 12400, 0, 12420, 0, 12440, 0, 12460, 0, 12480, 0, 12500, 0, 12520, 0, 12540, 0, 12560, 0, 12580, 0, 12600, 0, 12620, 0, 12640, 0, 12660, 0, 12680, 0, 12700, 0, 12720, 0, 12740, 0, 12760, 0, 12780, 0, 12800, 0, 12820, 0, 12840, 0, 12860, 0, 12880, 0, 12900, 0, 12920, 0, 12940, 0, 12960, 0, 12980, 0, 13000, 0, 13020, 0, 13040, 0, 13060, 0, 13080, 0, 13100, 0, 13120, 0, 13140, 0, 13160, 0, 13180, 0, 13200, 0, 13220, 0, 13240, 0, 13260, 0, 13280, 0, 13300, 0, 13320, 0, 13340, 0, 13360, 0, 13380, 0, 13400, 0, 13420, 0, 13440, 0, 13460, 0, 13480, 0, 13500, 0, 13520, 0, 13540, 0, 13560, 0, 13580, 0, 13600, 0, 13620, 0, 13640, 0, 13660, 0, 13680, 0, 13700, 0, 13720, 0, 13740, 0, 13760, 0, 13780, 0, 13800, 0, 13820, 0, 13840, 0, 13860, 0, 13880, 0, 13900, 0, 13920, 0, 13940, 0, 13960, 0, 13980, 0, 14000, 0, 14020, 0, 14040, 0, 14060, 0, 14080, 0, 14100, 0, 14120, 0, 14140, 0, 14160, 0, 14180, 0, 14200, 0, 14220, 0, 14240, 0, 14260, 0, 14280, 0, 14300, 0, 14320, 0, 14340, 0, 14360, 0, 14380, 0, 14400, 0, 14420, 0, 14440, 0, 14460, 0, 14480, 0, 14500, 0, 14520, 0, 14540, 0, 14560, 0, 14580, 0, 14600, 0, 14620, 0, 14640, 0, 14660, 0, 14680, 0, 14700, 0, 14720, 0, 14740, 0, 14760, 0, 14780, 0, 14800, 0, 14820, 0, 14840, 0, 14860, 0, 14880, 0, 14900, 0, 14920, 0, 14940, 0, 14960, 0, 14980, 0, 15000, 0, 15020, 0, 15040, 0, 15060, 0, 15080, 0, 15100, 0, 15120, 0, 15140, 0, 15160, 0, 15180, 0, 15200, 0, 15220, 0, 15240, 0, 15260, 0, 15280, 0, 15300, 0, 15320, 0, 15340, 0, 15360, 0, 15380, 0, 15400, 0, 15420, 0, 15440, 0, 15460, 0, 15480, 0, 15500, 0, 15520, 0, 15540, 0, 15560, 0, 15580, 0, 15600, 0, 15620, 0, 15640, 0, 15660, 0, 15680, 0, 15700, 0, 15720, 0, 15740, 0, 15760, 0, 15780, 0, 15800, 0, 15820, 0, 15840, 0, 15860, 0, 15880, 0, 15900, 0, 15920, 0, 15940, 0, 15960, 0, 15980, 0, 16000, 0, 16020, 0, 16040, 0, 16060, 0, 16080, 0, 16100, 0, 16120, 0, 16140, 0, 16160, 0, 16180, 0, 16200, 0, 16220, 0, 16240, 0, 16260, 0, 16280, 0, 16300, 0, 16320, 0, 16340, 0, 16360, 0, 16380, 0, 16400, 0, 16420, 0, 16440, 0, 16460, 0, 16480, 0, 16500, 0, 16520, 0, 16540, 0, 16560, 0, 16580, 0, 16600, 0, 16620, 0, 16640, 0, 16660, 0, 16680, 0, 16700, 0, 16720, 0, 16740, 0, 16760, 0, 16780, 0, 16800, 0, 16820, 0, 16840, 0, 16860, 0, 16880, 0, 16900, 0, 16920, 0, 16940, 0, 16960, 0, 16980, 0, 17000, 0, 17020, 0, 17040, 0, 17060, 0, 17080, 0, 17100, 0, 17120, 0, 17140, 0, 17160, 0, 17180, 0, 17200, 0, 17220, 0, 17240, 0, 17260, 0, 17280, 0, 17300, 0, 17320, 0, 17340, 0, 17360, 0, 17380, 0, 17400, 0, 17420, 0, 17440, 0, 17460, 0, 17480, 0, 17500, 0, 17520, 0, 17540, 0, 17560, 0, 17580, 0, 17600, 0, 17620, 0, 17640, 0, 17660, 0, 17680, 0, 17700, 0, 17720, 0, 17740, 0, 17760, 0, 17780, 0, 17800, 0, 17820, 0, 17840, 0, 17860, 0, 17880, 0, 17900, 0, 17920, 0, 17940, 0, 17960, 0, 17980, 0, 18000, 0, 18020, 0, 18040, 0, 18060, 0, 18080, 0, 18100, 0, 18120, 0, 18140, 0, 18160, 0, 18180, 0, 18200, 0, 18220, 0, 18240, 0, 18260, 0, 18280, 0, 18300, 0, 18320, 0, 18340, 0, 18360, 0, 18380, 0, 18400, 0, 18420, 0, 18440, 0, 18460, 0, 18480, 0, 18500, 0, 18520, 0, 18540, 0, 18560, 0, 18580, 0, 18600, 0, 18620, 0, 18640, 0, 18660, 0, 18680, 0, 18700, 0, 18720, 0, 18740, 0, 18760, 0, 18780, 0, 18800, 0, 18820, 0, 18840, 0, 18860, 0, 18880, 0, 18900, 0, 18920, 0, 18940, 0, 18960, 0, 18980, 0, 19000, 0, 19020, 0, 19040, 0, 19060, 0, 19080, 0, 19100, 0, 19120, 0, 19140, 0, 19160, 0, 19180, 0, 19200, 0, 19220, 0, 19240, 0, 19260, 0, 19280, 0, 19300, 0, 19320, 0, 19340, 0, 19360, 0, 19380, 0, 19400, 0, 19420, 0, 19440, 0, 19460, 0, 19480, 0, 19500, 0, 19520, 0, 19540, 0, 19560, 0, 19580, 0, 19600, 0, 19620, 0, 19640, 0, 19660, 0, 19680, 0, 19700, 0, 19720, 0, 19740, 0, 19760, 0, 19780, 0, 19800, 0, 19820, 0, 19840, 0, 19860, 0, 19880, 0, 19900, 0, 19920, 0, 19940, 0, 19960, 0, 19980, 0, 20000, 0, 20020, 0, 20040, 0, 20060, 0, 20080, 0, 20100, 0, 20120, 0, 20140, 0, 20160, 0, 20180, 0, 20200, 0, 20220, 0, 20240, 0, 20260, 0, 20280, 0, 20300, 0, 20320, 0, 20340, 0, 20360, 0, 20380, 0, 20400, 0, 20420, 0, 20440, 0, 20460, 0, 20480, 0, 20500, 0, 20520, 0, 20540, 0, 20560, 0, 20580, 0, 20600, 0, 20620, 0, 20640, 0, 20660, 0, 20680, 0, 20700, 0, 20720, 0, 20740, 0, 20760, 0, 20780, 0, 20800, 0, 20820, 0, 20840, 0, 20860, 0, 20880, 0, 20900, 0, 20920, 0, 20940, 0, 20960, 0, 20980, 0, 21000, 0, 21020, 0, 21040, 0, 21060, 0, 21080, 0, 21100, 0, 21120, 0, 21140, 0, 21160, 0, 21180, 0, 21200, 0, 21220, 0, 21240, 0, 21260, 0, 21280, 0, 21300, 0, 21320, 0, 21340, 0, 21360, 0, 21380, 0, 21400, 0, 21420, 0, 21440, 0, 21460, 0, 21480, 0, 21500, 0, 21520, 0, 21540, 0, 21560, 0, 21580, 0, 21600, 0, 21620, 0, 21640, 0, 21660, 0, 21680, 0, 21700, 0, 21720, 0, 21740, 0, 21760, 0, 21780, 0, 21800, 0, 21820, 0, 21840, 0, 21860, 0, 21880, 0, 21900, 0, 21920, 0, 21940, 0, 21960, 0, 21980, 0, 22000, 0, 22020, 0, 22040, 0, 22060, 0, 22080, 0, 22100, 0, 22120, 0, 22140, 0, 22160, 0, 22180, 0, 22200, 0, 22220, 0, 22240, 0, 22260, 0, 22280, 0, 22300, 0, 22320, 0, 22340, 0, 22360, 0, 22380, 0, 22400, 0, 22420, 0, 22440, 0, 22460, 0, 22480, 0, 22500, 0, 22520, 0, 22540, 0, 22560, 0, 22580, 0, 22600, 0, 22620, 0, 22640, 0, 22660, 0, 22680, 0, 22700, 0, 22720, 0, 22740, 0, 22760, 0, 22780, 0, 22800, 0, 22820, 0, 22840, 0, 22860, 0, 22880, 0, 22900, 0, 22920, 0, 22940, 0, 22960, 0, 22980, 0, 23000, 0, 23020, 0, 23040, 0, 23060, 0, 23080, 0, 23100, 0, 23120, 0, 23140, 0, 23160, 0, 23180, 0, 23200, 0, 23220, 0, 23240, 0, 23260, 0, 23280, 0, 23300, 0, 23320, 0, 23340, 0, 23360, 0, 23380, 0, 23400, 0, 23420, 0, 23440, 0, 23460, 0, 23480, 0, 23500, 0, 23520, 0, 23540, 0, 23560, 0, 23580, 0, 23600, 0, 23620, 0, 23640, 0, 23660, 0, 23680, 0, 23700, 0, 23720, 0, 23740, 0, 23760, 0, 23780, 0, 23800, 0, 23820, 0, 23840, 0, 23860, 0, 23880, 0, 23900, 0, 23920, 0, 23940, 0, 23960, 0, 23980, 0, 24000, 0, 24020, 0, 24040, 0, 24060, 0, 24080, 0, 24100, 0, 24120, 0, 24140, 0, 24160, 0, 24180, 0, 24200, 0, 24220, 0, 24240, 0, 24260, 0, 24280, 0, 24300, 0, 24320, 0, 24340, 0, 24360, 0, 24380, 0, 24400, 0, 24420, 0, 24440, 0, 24460, 0, 24480, 0, 24500, 0, 24520, 0, 24540, 0, 24560, 0, 24580, 0, 24600, 0, 24620, 0, 24640, 0, 24660, 0, 24680, 0, 24700, 0, 24720, 0, 24740, 0, 24760, 0, 24780, 0, 24800, 0, 24820, 0, 24840, 0, 24860, 0, 24880, 0, 24900, 0, 24920, 0, 24940, 0, 24960, 0, 24980, 0, 25000, 0, 25020, 0, 25040, 0, 25060, 0, 25080, 0, 25100, 0, 25120, 0, 25140, 0, 25160, 0, 25180, 0, 25200, 0, 25220, 0, 25240, 0, 25260, 0, 25280, 0, 25300, 0, 25320, 0, 25340, 0, 25360, 0, 25380, 0, 25400, 0, 25420, 0, 25440, 0, 25460, 0, 25480, 0, 25500, 0, 25520, 0, 25540, 0, 25560, 0, 25580, 0, 25600, 0, 25620, 0, 25640, 0, 25660, 0, 25680, 0, 25700, 0, 25720, 0, 25740, 0, 25760, 0, 25780, 0, 25800, 0, 25820, 0, 25840, 0, 25860, 0, 25880, 0, 25900, 0, 25920, 0, 25940, 0, 25960, 0, 25980, 0, 26000, 0, 26020, 0, 26040, 0, 26060, 0, 26080, 0, 26100, 0, 26120, 0, 26140, 0, 26160, 0, 26180, 0, 26200, 0, 26220, 0, 26240, 0, 26260, 0, 26280, 0, 26300, 0, 26320, 0, 26340, 0, 26360, 0, 26380, 0, 26400, 0, 26420, 0, 26440, 0, 26460, 0, 26480, 0, 26500, 0, 26520, 0, 26540, 0, 26560, 0, 26580, 0, 26600, 0, 26620, 0, 26640, 0, 26660, 0, 26680, 0, 26700, 0, 26720, 0, 26740, 0, 26760, 0, 26780, 0, 26800, 0, 26820, 0, 26840, 0, 26860, 0, 26880, 0, 26900, 0, 26920, 0, 26940, 0, 26960, 0, 26980, 0, 27000, 0, 27020, 0, 27040, 0, 27060, 0, 27080, 0, 27100, 0, 27120, 0, 27140, 0, 27160, 0, 27180, 0, 27200, 0, 27220, 0, 27240, 0, 27260, 0, 27280, 0, 27300, 0, 27320, 0, 27340, 0, 27360, 0, 27380, 0, 27400, 0, 27420, 0, 27440, 0, 27460, 0, 27480, 0, 27500, 0, 27520, 0, 27540, 0, 27560, 0, 27580, 0, 27600, 0, 27620, 0, 27640, 0, 27660, 0, 27680, 0, 27700, 0, 27720, 0, 27740, 0, 27760, 0, 27780, 0, 27800, 0, 27820, 0, 27840, 0, 27860, 0, 27880, 0, 27900, 0, 27920, 0, 27940, 0, 27960, 0, 27980, 0, 28000, 0, 28020, 0, 28040, 0, 28060, 0, 28080, 0, 28100, 0, 28120, 0, 28140, 0, 28160, 0, 28180, 0, 28200, 0, 28220, 0, 28240, 0, 28260, 0, 28280, 0, 28300, 0, 28320, 0, 28340, 0, 28360, 0, 28380, 0, 28400, 0, 28420, 0, 28440, 0, 28460, 0, 28480, 0, 28500, 0, 28520, 0, 28540, 0, 28560, 0, 28580, 0, 28600, 0, 28620, 0, 28640, 0, 28660, 0, 28680, 0, 28700, 0, 28720, 0, 28740, 0, 28760, 0, 28780, 0, 28800, 0, 28820, 0, 28840, 0, 28860, 0, 28880, 0, 28900, 0, 28920, 0, 28940, 0, 28960, 0, 28980, 0, 29000, 0, 29020, 0, 29040, 0, 29060, 0, 29080, 0, 29100, 0, 29120, 0, 29140, 0, 29160, 0, 29180, 0, 29200, 0, 29220, 0, 29240, 0, 29260, 0, 29280, 0, 29300, 0, 29320, 0, 29340, 0, 29360, 0, 29380, 0, 29400, 0, 29420, 0, 29440, 0, 29460, 0, 29480, 0, 29500, 0, 29520, 0, 29540, 0, 29560, 0, 29580, 0, 29600, 0, 29620, 0, 29640, 0, 29660, 0, 29680, 0, 29700, 0, 29720, 0, 29740, 0, 29760, 0, 29780, 0, 29800, 0, 29820, 0, 29840, 0, 29860, 0, 29880, 0, 29900, 0, 29920, 0, 29940, 0, 29960, 0, 29980, 0, 30000, 0, 30020, 0, 30040, 0, 30060, 0, 30080, 0, 30100, 0, 30120, 0, 30140, 0, 30160, 0, 30180, 0, 30200, 0, 30220, 0, 30240, 0, 30260, 0, 30280, 0, 30300, 0, 30320, 0, 30340, 0, 30360, 0, 30380, 0, 30400, 0, 30420, 0, 30440, 0, 30460, 0, 30480, 0, 30500, 0, 30520, 0, 30540, 0, 30560, 0, 30580, 0, 30600, 0, 30620, 0, 30640, 0, 30660, 0, 30680, 0, 30700, 0, 30720, 0, 30740, 0, 30760, 0, 30780, 0, 30800, 0, 30820, 0, 30840, 0, 30860, 0, 30880, 0, 30900, 0, 30920, 0, 30940, 0, 30960, 0, 30980, 0, 31000, 0, 31020, 0, 31040, 0, 31060, 0, 31080, 0, 31100, 0, 31120, 0, 31140, 0, 31160, 0, 31180, 0, 31200, 0, 31220, 0, 31240, 0, 31260, 0, 31280, 0, 31300, 0, 31320, 0, 31340, 0, 31360, 0, 31380, 0, 31400, 0, 31420, 0, 31440, 0, 31460, 0, 31480, 0, 31500, 0, 31520, 0, 31540, 0, 31560, 0, 31580, 0, 31600, 0, 31620, 0, 31640, 0, 31660, 0, 31680, 0, 31700, 0, 31720, 0, 31740, 0, 31760, 0, 31780, 0, 31800, 0, 31820, 0, 31840, 0, 31860, 0, 31880, 0, 31900, 0, 31920, 0, 31940, 0, 31960, 0, 31980, 0, 32000, 0, 32020, 0, 32040, 0, 32060, 0, 32080, 0, 32100, 0, 32120, 0, 32140, 0, 32160, 0, 32180, 0, 32200, 0, 32220, 0, 32240, 0, 32260, 0, 32280, 0, 32300, 0, 32320, 0, 32340, 0, 32360, 0, 32380, 0, 32400, 0, 32420, 0, 32440, 0, 32460, 0, 32480, 0, 32500, 0, 32520, 0, 32540, 0, 32560, 0, 32580, 0, 32600, 0, 32620, 0, 32640, 0, 32660, 0, 32680, 0, 32700, 0, 32720, 0, 32740, 0, 32760, 0, 32780, 0, 32800, 0, 32820, 0, 32840, 0, 32860, 0, 32880, 0, 32900, 0, 32920, 0, 32940, 0, 32960, 0, 32980, 0, 33000, 0, 33020, 0, 33040, 0, 33060, 0, 33080, 0, 33100, 0, 33120, 0, 33140, 0, 33160, 0, 33180, 0, 33200, 0, 33220, 0, 33240, 0, 33260, 0, 33280, 0, 33300, 0, 33320, 0, 33340, 0, 33360, 0, 33380, 0, 33400, 0, 33420, 0, 33440, 0, 33460, 0, 33480, 0, 33500, 0, 33520, 0, 33540, 0, 33560, 0, 33580, 0, 33600, 0, 33620, 0, 33640, 0, 33660, 0, 33680, 0, 33700, 0, 33720, 0, 33740, 0, 33760, 0, 33780, 0, 33800, 0, 33820, 0, 33840, 0, 33860, 0, 33880, 0, 33900, 0, 33920, 0, 33940, 0, 33960, 0, 33980, 0, 34000, 0, 34020, 0, 34040, 0, 34060, 0, 34080, 0, 34100, 0, 34120, 0, 34140, 0, 34160, 0, 34180, 0, 34200, 0, 34220, 0, 34240, 0, 34260, 0, 34280, 0, 34300, 0, 34320, 0, 34340, 0, 34360, 0, 34380, 0, 34400, 0, 34420, 0, 34440, 0, 34460, 0, 34480, 0, 34500, 0, 34520, 0, 34540, 0, 34560, 0, 34580, 0, 34600, 0, 34620, 0, 34640, 0, 34660, 0, 34680, 0, 34700, 0, 34720, 0, 34740, 0, 34760, 0, 34780, 0, 34800, 0, 34820, 0, 34840, 0, 34860, 0, 34880, 0, 34900, 0, 34920, 0, 34940, 0, 34960, 0, 34980, 0, 35000, 0, 35020, 0, 35040, 0, 35060, 0, 35080, 0, 35100, 0, 35120, 0, 35140, 0, 35160, 0, 35180, 0, 35200, 0, 35220, 0, 35240, 0, 35260, 0, 35280, 0, 35300, 0, 35320, 0, 35340, 0, 35360, 0, 35380, 0, 35400, 0, 35420, 0, 35440, 0, 35460, 0, 35480, 0, 35500, 0, 35520, 0, 35540, 0, 35560, 0, 35580, 0, 35600, 0, 35620, 0, 35640, 0, 35660, 0, 35680, 0, 35700, 0, 35720, 0, 35740, 0, 35760, 0, 35780, 0, 35800, 0, 35820, 0, 35840, 0, 35860, 0, 35880, 0, 35900, 0, 35920, 0, 35940, 0, 35960, 0, 35980, 0, 36000, 0, 36020, 0, 36040, 0, 36060, 0, 36080, 0, 36100, 0, 36120, 0, 36140, 0, 36160, 0, 36180, 0, 36200, 0, 36220, 0, 36240, 0, 36260, 0, 36280, 0, 36300, 0, 36320, 0, 36340, 0, 36360, 0, 36380, 0, 36400, 0, 36420, 0, 36440, 0, 36460, 0, 36480, 0, 36500, 0, 36520, 0, 36540, 0, 36560, 0, 36580, 0, 36600, 0, 36620, 0, 36640, 0, 36660, 0, 36680, 0, 36700, 0, 36720, 0, 36740, 0, 36760, 0, 36780, 0, 36800, 0, 36820, 0, 36840, 0, 36860, 0, 36880, 0, 36900, 0, 36920, 0, 36940, 0, 36960, 0, 36980, 0, 37000, 0, 37020, 0, 37040, 0, 37060, 0, 37080, 0, 37100, 0, 37120, 0, 37140, 0, 37160, 0, 37180, 0, 37200, 0, 37220, 0, 37240, 0, 37260, 0, 37280, 0, 37300, 0, 37320, 0, 37340, 0, 37360, 0, 37380, 0, 37400, 0, 37420, 0, 37440, 0, 37460, 0, 37480, 0, 37500, 0, 37520, 0, 37540, 0, 37560, 0, 37580, 0, 37600, 0, 37620, 0, 37640, 0, 37660, 0, 37680, 0, 37700, 0, 37720, 0, 37740, 0, 37760, 0, 37780, 0, 37800, 0, 37820, 0, 37840, 0, 37860, 0, 37880, 0, 37900, 0, 37920, 0, 37940, 0, 37960, 0, 37980, 0, 38000, 0, 38020, 0, 38040, 0, 38060, 0, 38080, 0, 38100, 0, 38120, 0, 38140, 0, 38160, 0, 38180, 0, 38200, 0, 38220, 0, 38240, 0, 38260, 0, 38280, 0, 38300, 0, 38320, 0, 38340, 0, 38360, 0, 38380, 0, 38400, 0, 38420, 0, 38440, 0, 38460, 0, 38480, 0, 38500, 0, 38520, 0, 38540, 0, 38560, 0, 38580, 0, 38600, 0, 38620, 0, 38640, 0, 38660, 0, 38680, 0, 38700, 0, 38720, 0, 38740, 0, 38760, 0, 38780, 0, 38800, 0, 38820, 0, 38840, 0, 38860, 0, 38880, 0, 38900, 0, 38920, 0, 38940, 0, 38960, 0, 38980, 0, 39000, 0, 39020, 0, 39040, 0, 39060, 0, 39080, 0, 39100, 0, 39120, 0, 39140, 0, 39160, 0, 39180, 0, 39200, 0, 39220, 0, 39240, 0, 39260, 0, 39280, 0, 39300, 0, 39320, 0, 39340, 0, 39360, 0, 39380, 0, 39400, 0, 39420, 0, 39440, 0, 39460, 0, 39480, 0, 39500, 0, 39520, 0, 39540, 0, 39560, 0, 39580, 0, 39600, 0, 39620, 0, 39640, 0, 39660, 0, 39680, 0, 39700, 0, 39720, 0, 39740, 0, 39760, 0, 39780, 0, 39800, 0, 39820, 0, 39840, 0, 39860, 0, 39880, 0, 39900, 0, 39920, 0, 39940, 0, 39960, 0, 39980, 0, 39999, 0, 40000, 2000, 0, 2000)
uv = PackedVector2Array(0, 0, 80, 0, 160, 0, 240, 0, 320, 0, 400, 0, 480, 0, 560, 0, 640, 0, 720, 0, 800, 0, 880, 0, 960, 0, 1040, 0, 1120, 0, 1200, 0, 1280, 0, 1360, 0, 1440, 0, 1520, 0, 1600, 0, 1680, 0, 1760, 0, 1840, 0, 1920, 0, 2000, 0, 2080, 0, 2160, 0, 2240, 0, 2320, 0, 2400, 0, 2480, 0, 2560, 0, 2640, 0, 2720, 0, 2800, 0, 2880, 0, 2960, 0, 3040, 0, 3120, 0, 3200, 0, 3280, 0, 3360, 0, 3440, 0, 3520, 0, 3600, 0, 3680, 0, 3760, 0, 3840, 0, 3920, 0, 4000, 0, 4080, 0, 4160, 0, 4240, 0, 4320, 0, 4400, 0, 4480, 0, 4560, 0, 4640, 0, 4720, 0, 4800, 0, 4880, 0, 4960, 0, 5040, 0, 5120, 0, 5200, 0, 5280, 0, 5360, 0, 5440, 0, 5520, 0, 5600, 0, 5680, 0, 5760, 0, 5840, 0, 5920, 0, 6000, 0, 6080, 0, 6160, 0, 6240, 0, 6320, 0, 6400, 0, 6480, 0, 6560, 0, 6640, 0, 6720, 0, 6800, 0, 6880, 0, 6960, 0, 7040, 0, 7120, 0, 7200, 0, 7280, 0, 7360, 0, 7440, 0, 7520, 0, 7600, 0, 7680, 0, 7760, 0, 7840, 0, 7920, 0, 8000, 0, 8080, 0, 8160, 0, 8240, 0, 8320, 0, 8400, 0, 8480, 0, 8560, 0, 8640, 0, 8720, 0, 8800, 0, 8880, 0, 8960, 0, 9040, 0, 9120, 0, 9200, 0, 9280, 0, 9360, 0, 9440, 0, 9520, 0, 9600, 0, 9680, 0, 9760, 0, 9840, 0, 9920, 0, 10000, 0, 10080, 0, 10160, 0, 10240, 0, 10320, 0, 10400, 0, 10480, 0, 10560, 0, 10640, 0, 10720, 0, 10800, 0, 10880, 0, 10960, 0, 11040, 0, 11120, 0, 11200, 0, 11280, 0, 11360, 0, 11440, 0, 11520, 0, 11600, 0, 11680, 0, 11760, 0, 11840, 0, 11920, 0, 12000, 0, 12080, 0, 12160, 0, 12240, 0, 12320, 0, 12400, 0, 12480, 0, 12560, 0, 12640, 0, 12720, 0, 12800, 0, 12880, 0, 12960, 0, 13040, 0, 13120, 0, 13200, 0, 13280, 0, 13360, 0, 13440, 0, 13520, 0, 13600, 0, 13680, 0, 13760, 0, 13840, 0, 13920, 0, 14000, 0, 14080, 0, 14160, 0, 14240, 0, 14320, 0, 14400, 0, 14480, 0, 14560, 0, 14640, 0, 14720, 0, 14800, 0, 14880, 0, 14960, 0, 15040, 0, 15120, 0, 15200, 0, 15280, 0, 15360, 0, 15440, 0, 15520, 0, 15600, 0, 15680, 0, 15760, 0, 15840, 0, 15920, 0, 16000, 0, 16080, 0, 16160, 0, 16240, 0, 16320, 0, 16400, 0, 16480, 0, 16560, 0, 16640, 0, 16720, 0, 16800, 0, 16880, 0, 16960, 0, 17040, 0, 17120, 0, 17200, 0, 17280, 0, 17360, 0, 17440, 0, 17520, 0, 17600, 0, 17680, 0, 17760, 0, 17840, 0, 17920, 0, 18000, 0, 18080, 0, 18160, 0, 18240, 0, 18320, 0, 18400, 0, 18480, 0, 18560, 0, 18640, 0, 18720, 0, 18800, 0, 18880, 0, 18960, 0, 19040, 0, 19120, 0, 19200, 0, 19280, 0, 19360, 0, 19440, 0, 19520, 0, 19600, 0, 19680, 0, 19760, 0, 19840, 0, 19920, 0, 20000, 0, 20080, 0, 20160, 0, 20240, 0, 20320, 0, 20400, 0, 20480, 0, 20560, 0, 20640, 0, 20720, 0, 20800, 0, 20880, 0, 20960, 0, 21040, 0, 21120, 0, 21200, 0, 21280, 0, 21360, 0, 21440, 0, 21520, 0, 21600, 0, 21680, 0, 21760, 0, 21840, 0, 21920, 0, 22000, 0, 22080, 0, 22160, 0, 22240, 0, 22320, 0, 22400, 0, 22480, 0, 22560, 0, 22640, 0, 22720, 0, 22800, 0, 22880, 0, 22960, 0, 23040, 0, 23120, 0, 23200, 0, 23280, 0, 23360, 0, 23440, 0, 23520, 0, 23600, 0, 23680, 0, 23760, 0, 23840, 0, 23920, 0, 24000, 0, 24080, 0, 24160, 0, 24240, 0, 24320, 0, 24400, 0, 24480, 0, 24560, 0, 24640, 0, 24720, 0, 24800, 0, 24880, 0, 24960, 0, 25040, 0, 25120, 0, 25200, 0, 25280, 0, 25360, 0, 25440, 0, 25520, 0, 25600, 0, 25680, 0, 25760, 0, 25840, 0, 25920, 0, 26000, 0, 26080, 0, 26160, 0, 26240, 0, 26320, 0, 26400, 0, 26480, 0, 26560, 0, 26640, 0, 26720, 0, 26800, 0, 26880, 0, 26960, 0, 27040, 0, 27120, 0, 27200, 0, 27280, 0, 27360, 0, 27440, 0, 27520, 0, 27600, 0, 27680, 0, 27760, 0, 27840, 0, 27920, 0, 28000, 0, 28080, 0, 28160, 0, 28240, 0, 28320, 0, 28400, 0, 28480, 0, 28560, 0, 28640, 0, 28720, 0, 28800, 0, 28880, 0, 28960, 0, 29040, 0, 29120, 0, 29200, 0, 29280, 0, 29360, 0, 29440, 0, 29520, 0, 29600, 0, 29680, 0, 29760, 0, 29840, 0, 29920, 0, 30000, 0, 30080, 0, 30160, 0, 30240, 0, 30320, 0, 30400, 0, 30480, 0, 30560, 0, 30640, 0, 30720, 0, 30800, 0, 30880, 0, 30960, 0, 31040, 0, 31120, 0, 31200, 0, 31280, 0, 31360, 0, 31440, 0, 31520, 0, 31600, 0, 31680, 0, 31760, 0, 31840, 0, 31920, 0, 32000, 0, 32080, 0, 32160, 0, 32240, 0, 32320, 0, 32400, 0, 32480, 0, 32560, 0, 32640, 0, 32720, 0, 32800, 0, 32880, 0, 32960, 0, 33040, 0, 33120, 0, 33200, 0, 33280, 0, 33360, 0, 33440, 0, 33520, 0, 33600, 0, 33680, 0, 33760, 0, 33840, 0, 33920, 0, 34000, 0, 34080, 0, 34160, 0, 34240, 0, 34320, 0, 34400, 0, 34480, 0, 34560, 0, 34640, 0, 34720, 0, 34800, 0, 34880, 0, 34960, 0, 35040, 0, 35120, 0, 35200, 0, 35280, 0, 35360, 0, 35440, 0, 35520, 0, 35600, 0, 35680, 0, 35760, 0, 35840, 0, 35920, 0, 36000, 0, 36080, 0, 36160, 0, 36240, 0, 36320, 0, 36400, 0, 36480, 0, 36560, 0, 36640, 0, 36720, 0, 36800, 0, 36880, 0, 36960, 0, 37040, 0, 37120, 0, 37200, 0, 37280, 0, 37360, 0, 37440, 0, 37520, 0, 37600, 0, 37680, 0, 37760, 0, 37840, 0, 37920, 0, 38000, 0, 38080, 0, 38160, 0, 38240, 0, 38320, 0, 38400, 0, 38480, 0, 38560, 0, 38640, 0, 38720, 0, 38800, 0, 38880, 0, 38960, 0, 39040, 0, 39120, 0, 39200, 0, 39280, 0, 39360, 0, 39440, 0, 39520, 0, 39600, 0, 39680, 0, 39760, 0, 39840, 0, 39920, 0, 40000, 0, 40080, 0, 40160, 0, 40240, 0, 40320, 0, 40400, 0, 40480, 0, 40560, 0, 40640, 0, 40720, 0, 40800, 0, 40880, 0, 40960, 0, 41040, 0, 41120, 0, 41200, 0, 41280, 0, 41360, 0, 41440, 0, 41520, 0, 41600, 0, 41680, 0, 41760, 0, 41840, 0, 41920, 0, 42000, 0, 42080, 0, 42160, 0, 42240, 0, 42320, 0, 42400, 0, 42480, 0, 42560, 0, 42640, 0, 42720, 0, 42800, 0, 42880, 0, 42960, 0, 43040, 0, 43120, 0, 43200, 0, 43280, 0, 43360, 0, 43440, 0, 43520, 0, 43600, 0, 43680, 0, 43760, 0, 43840, 0, 43920, 0, 44000, 0, 44080, 0, 44160, 0, 44240, 0, 44320, 0, 44400, 0, 44480, 0, 44560, 0, 44640, 0, 44720, 0, 44800, 0, 44880, 0, 44960, 0, 45040, 0, 45120, 0, 45200, 0, 45280, 0, 45360, 0, 45440, 0, 45520, 0, 45600, 0, 45680, 0, 45760, 0, 45840, 0, 45920, 0, 46000, 0, 46080, 0, 46160, 0, 46240, 0, 46320, 0, 46400, 0, 46480, 0, 46560, 0, 46640, 0, 46720, 0, 46800, 0, 46880, 0, 46960, 0, 47040, 0, 47120, 0, 47200, 0, 47280, 0, 47360, 0, 47440, 0, 47520, 0, 47600, 0, 47680, 0, 47760, 0, 47840, 0, 47920, 0, 48000, 0, 48080, 0, 48160, 0, 48240, 0, 48320, 0, 48400, 0, 48480, 0, 48560, 0, 48640, 0, 48720, 0, 48800, 0, 48880, 0, 48960, 0, 49040, 0, 49120, 0, 49200, 0, 49280, 0, 49360, 0, 49440, 0, 49520, 0, 49600, 0, 49680, 0, 49760, 0, 49840, 0, 49920, 0, 50000, 0, 50080, 0, 50160, 0, 50240, 0, 50320, 0, 50400, 0, 50480, 0, 50560, 0, 50640, 0, 50720, 0, 50800, 0, 50880, 0, 50960, 0, 51040, 0, 51120, 0, 51200, 0, 51280, 0, 51360, 0, 51440, 0, 51520, 0, 51600, 0, 51680, 0, 51760, 0, 51840, 0, 51920, 0, 52000, 0, 52080, 0, 52160, 0, 52240, 0, 52320, 0, 52400, 0, 52480, 0, 52560, 0, 52640, 0, 52720, 0, 52800, 0, 52880, 0, 52960, 0, 53040, 0, 53120, 0, 53200, 0, 53280, 0, 53360, 0, 53440, 0, 53520, 0, 53600, 0, 53680, 0, 53760, 0, 53840, 0, 53920, 0, 54000, 0, 54080, 0, 54160, 0, 54240, 0, 54320, 0, 54400, 0, 54480, 0, 54560, 0, 54640, 0, 54720, 0, 54800, 0, 54880, 0, 54960, 0, 55040, 0, 55120, 0, 55200, 0, 55280, 0, 55360, 0, 55440, 0, 55520, 0, 55600, 0, 55680, 0, 55760, 0, 55840, 0, 55920, 0, 56000, 0, 56080, 0, 56160, 0, 56240, 0, 56320, 0, 56400, 0, 56480, 0, 56560, 0, 56640, 0, 56720, 0, 56800, 0, 56880, 0, 56960, 0, 57040, 0, 57120, 0, 57200, 0, 57280, 0, 57360, 0, 57440, 0, 57520, 0, 57600, 0, 57680, 0, 57760, 0, 57840, 0, 57920, 0, 58000, 0, 58080, 0, 58160, 0, 58240, 0, 58320, 0, 58400, 0, 58480, 0, 58560, 0, 58640, 0, 58720, 0, 58800, 0, 58880, 0, 58960, 0, 59040, 0, 59120, 0, 59200, 0, 59280, 0, 59360, 0, 59440, 0, 59520, 0, 59600, 0, 59680, 0, 59760, 0, 59840, 0, 59920, 0, 60000, 0, 60080, 0, 60160, 0, 60240, 0, 60320, 0, 60400, 0, 60480, 0, 60560, 0, 60640, 0, 60720, 0, 60800, 0, 60880, 0, 60960, 0, 61040, 0, 61120, 0, 61200, 0, 61280, 0, 61360, 0, 61440, 0, 61520, 0, 61600, 0, 61680, 0, 61760, 0, 61840, 0, 61920, 0, 62000, 0, 62080, 0, 62160, 0, 62240, 0, 62320, 0, 62400, 0, 62480, 0, 62560, 0, 62640, 0, 62720, 0, 62800, 0, 62880, 0, 62960, 0, 63040, 0, 63120, 0, 63200, 0, 63280, 0, 63360, 0, 63440, 0, 63520, 0, 63600, 0, 63680, 0, 63760, 0, 63840, 0, 63920, 0, 64000, 0, 64080, 0, 64160, 0, 64240, 0, 64320, 0, 64400, 0, 64480, 0, 64560, 0, 64640, 0, 64720, 0, 64800, 0, 64880, 0, 64960, 0, 65040, 0, 65120, 0, 65200, 0, 65280, 0, 65360, 0, 65440, 0, 65520, 0, 65600, 0, 65680, 0, 65760, 0, 65840, 0, 65920, 0, 66000, 0, 66080, 0, 66160, 0, 66240, 0, 66320, 0, 66400, 0, 66480, 0, 66560, 0, 66640, 0, 66720, 0, 66800, 0, 66880, 0, 66960, 0, 67040, 0, 67120, 0, 67200, 0, 67280, 0, 67360, 0, 67440, 0, 67520, 0, 67600, 0, 67680, 0, 67760, 0, 67840, 0, 67920, 0, 68000, 0, 68080, 0, 68160, 0, 68240, 0, 68320, 0, 68400, 0, 68480, 0, 68560, 0, 68640, 0, 68720, 0, 68800, 0, 68880, 0, 68960, 0, 69040, 0, 69120, 0, 69200, 0, 69280, 0, 69360, 0, 69440, 0, 69520, 0, 69600, 0, 69680, 0, 69760, 0, 69840, 0, 69920, 0, 70000, 0, 70080, 0, 70160, 0, 70240, 0, 70320, 0, 70400, 0, 70480, 0, 70560, 0, 70640, 0, 70720, 0, 70800, 0, 70880, 0, 70960, 0, 71040, 0, 71120, 0, 71200, 0, 71280, 0, 71360, 0, 71440, 0, 71520, 0, 71600, 0, 71680, 0, 71760, 0, 71840, 0, 71920, 0, 72000, 0, 72080, 0, 72160, 0, 72240, 0, 72320, 0, 72400, 0, 72480, 0, 72560, 0, 72640, 0, 72720, 0, 72800, 0, 72880, 0, 72960, 0, 73040, 0, 73120, 0, 73200, 0, 73280, 0, 73360, 0, 73440, 0, 73520, 0, 73600, 0, 73680, 0, 73760, 0, 73840, 0, 73920, 0, 74000, 0, 74080, 0, 74160, 0, 74240, 0, 74320, 0, 74400, 0, 74480, 0, 74560, 0, 74640, 0, 74720, 0, 74800, 0, 74880, 0, 74960, 0, 75040, 0, 75120, 0, 75200, 0, 75280, 0, 75360, 0, 75440, 0, 75520, 0, 75600, 0, 75680, 0, 75760, 0, 75840, 0, 75920, 0, 76000, 0, 76080, 0, 76160, 0, 76240, 0, 76320, 0, 76400, 0, 76480, 0, 76560, 0, 76640, 0, 76720, 0, 76800, 0, 76880, 0, 76960, 0, 77040, 0, 77120, 0, 77200, 0, 77280, 0, 77360, 0, 77440, 0, 77520, 0, 77600, 0, 77680, 0, 77760, 0, 77840, 0, 77920, 0, 78000, 0, 78080, 0, 78160, 0, 78240, 0, 78320, 0, 78400, 0, 78480, 0, 78560, 0, 78640, 0, 78720, 0, 78800, 0, 78880, 0, 78960, 0, 79040, 0, 79120, 0, 79200, 0, 79280, 0, 79360, 0, 79440, 0, 79520, 0, 79600, 0, 79680, 0, 79760, 0, 79840, 0, 79920, 0, 80000, 0, 80080, 0, 80160, 0, 80240, 0, 80320, 0, 80400, 0, 80480, 0, 80560, 0, 80640, 0, 80720, 0, 80800, 0, 80880, 0, 80960, 0, 81040, 0, 81120, 0, 81200, 0, 81280, 0, 81360, 0, 81440, 0, 81520, 0, 81600, 0, 81680, 0, 81760, 0, 81840, 0, 81920, 0, 82000, 0, 82080, 0, 82160, 0, 82240, 0, 82320, 0, 82400, 0, 82480, 0, 82560, 0, 82640, 0, 82720, 0, 82800, 0, 82880, 0, 82960, 0, 83040, 0, 83120, 0, 83200, 0, 83280, 0, 83360, 0, 83440, 0, 83520, 0, 83600, 0, 83680, 0, 83760, 0, 83840, 0, 83920, 0, 84000, 0, 84080, 0, 84160, 0, 84240, 0, 84320, 0, 84400, 0, 84480, 0, 84560, 0, 84640, 0, 84720, 0, 84800, 0, 84880, 0, 84960, 0, 85040, 0, 85120, 0, 85200, 0, 85280, 0, 85360, 0, 85440, 0, 85520, 0, 85600, 0, 85680, 0, 85760, 0, 85840, 0, 85920, 0, 86000, 0, 86080, 0, 86160, 0, 86240, 0, 86320, 0, 86400, 0, 86480, 0, 86560, 0, 86640, 0, 86720, 0, 86800, 0, 86880, 0, 86960, 0, 87040, 0, 87120, 0, 87200, 0, 87280, 0, 87360, 0, 87440, 0, 87520, 0, 87600, 0, 87680, 0, 87760, 0, 87840, 0, 87920, 0, 88000, 0, 88080, 0, 88160, 0, 88240, 0, 88320, 0, 88400, 0, 88480, 0, 88560, 0, 88640, 0, 88720, 0, 88800, 0, 88880, 0, 88960, 0, 89040, 0, 89120, 0, 89200, 0, 89280, 0, 89360, 0, 89440, 0, 89520, 0, 89600, 0, 89680, 0, 89760, 0, 89840, 0, 89920, 0, 90000, 0, 90080, 0, 90160, 0, 90240, 0, 90320, 0, 90400, 0, 90480, 0, 90560, 0, 90640, 0, 90720, 0, 90800, 0, 90880, 0, 90960, 0, 91040, 0, 91120, 0, 91200, 0, 91280, 0, 91360, 0, 91440, 0, 91520, 0, 91600, 0, 91680, 0, 91760, 0, 91840, 0, 91920, 0, 92000, 0, 92080, 0, 92160, 0, 92240, 0, 92320, 0, 92400, 0, 92480, 0, 92560, 0, 92640, 0, 92720, 0, 92800, 0, 92880, 0, 92960, 0, 93040, 0, 93120, 0, 93200, 0, 93280, 0, 93360, 0, 93440, 0, 93520, 0, 93600, 0, 93680, 0, 93760, 0, 93840, 0, 93920, 0, 94000, 0, 94080, 0, 94160, 0, 94240, 0, 94320, 0, 94400, 0, 94480, 0, 94560, 0, 94640, 0, 94720, 0, 94800, 0, 94880, 0, 94960, 0, 95040, 0, 95120, 0, 95200, 0, 95280, 0, 95360, 0, 95440, 0, 95520, 0, 95600, 0, 95680, 0, 95760, 0, 95840, 0, 95920, 0, 96000, 0, 96080, 0, 96160, 0, 96240, 0, 96320, 0, 96400, 0, 96480, 0, 96560, 0, 96640, 0, 96720, 0, 96800, 0, 96880, 0, 96960, 0, 97040, 0, 97120, 0, 97200, 0, 97280, 0, 97360, 0, 97440, 0, 97520, 0, 97600, 0, 97680, 0, 97760, 0, 97840, 0, 97920, 0, 98000, 0, 98080, 0, 98160, 0, 98240, 0, 98320, 0, 98400, 0, 98480, 0, 98560, 0, 98640, 0, 98720, 0, 98800, 0, 98880, 0, 98960, 0, 99040, 0, 99120, 0, 99200, 0, 99280, 0, 99360, 0, 99440, 0, 99520, 0, 99600, 0, 99680, 0, 99760, 0, 99840, 0, 99920, 0, 100000, 0, 100080, 0, 100160, 0, 100240, 0, 100320, 0, 100400, 0, 100480, 0, 100560, 0, 100640, 0, 100720, 0, 100800, 0, 100880, 0, 100960, 0, 101040, 0, 101120, 0, 101200, 0, 101280, 0, 101360, 0, 101440, 0, 101520, 0, 101600, 0, 101680, 0, 101760, 0, 101840, 0, 101920, 0, 102000, 0, 102080, 0, 102160, 0, 102240, 0, 102320, 0, 102400, 0, 102480, 0, 102560, 0, 102640, 0, 102720, 0, 102800, 0, 102880, 0, 102960, 0, 103040, 0, 103120, 0, 103200, 0, 103280, 0, 103360, 0, 103440, 0, 103520, 0, 103600, 0, 103680, 0, 103760, 0, 103840, 0, 103920, 0, 104000, 0, 104080, 0, 104160, 0, 104240, 0, 104320, 0, 104400, 0, 104480, 0, 104560, 0, 104640, 0, 104720, 0, 104800, 0, 104880, 0, 104960, 0, 105040, 0, 105120, 0, 105200, 0, 105280, 0, 105360, 0, 105440, 0, 105520, 0, 105600, 0, 105680, 0, 105760, 0, 105840, 0, 105920, 0, 106000, 0, 106080, 0, 106160, 0, 106240, 0, 106320, 0, 106400, 0, 106480, 0, 106560, 0, 106640, 0, 106720, 0, 106800, 0, 106880, 0, 106960, 0, 107040, 0, 107120, 0, 107200, 0, 107280, 0, 107360, 0, 107440, 0, 107520, 0, 107600, 0, 107680, 0, 107760, 0, 107840, 0, 107920, 0, 108000, 0, 108080, 0, 108160, 0, 108240, 0, 108320, 0, 108400, 0, 108480, 0, 108560, 0, 108640, 0, 108720, 0, 108800, 0, 108880, 0, 108960, 0, 109040, 0, 109120, 0, 109200, 0, 109280, 0, 109360, 0, 109440, 0, 109520, 0, 109600, 0, 109680, 0, 109760, 0, 109840, 0, 109920, 0, 110000, 0, 110080, 0, 110160, 0, 110240, 0, 110320, 0, 110400, 0, 110480, 0, 110560, 0, 110640, 0, 110720, 0, 110800, 0, 110880, 0, 110960, 0, 111040, 0, 111120, 0, 111200, 0, 111280, 0, 111360, 0, 111440, 0, 111520, 0, 111600, 0, 111680, 0, 111760, 0, 111840, 0, 111920, 0, 112000, 0, 112080, 0, 112160, 0, 112240, 0, 112320, 0, 112400, 0, 112480, 0, 112560, 0, 112640, 0, 112720, 0, 112800, 0, 112880, 0, 112960, 0, 113040, 0, 113120, 0, 113200, 0, 113280, 0, 113360, 0, 113440, 0, 113520, 0, 113600, 0, 113680, 0, 113760, 0, 113840, 0, 113920, 0, 114000, 0, 114080, 0, 114160, 0, 114240, 0, 114320, 0, 114400, 0, 114480, 0, 114560, 0, 114640, 0, 114720, 0, 114800, 0, 114880, 0, 114960, 0, 115040, 0, 115120, 0, 115200, 0, 115280, 0, 115360, 0, 115440, 0, 115520, 0, 115600, 0, 115680, 0, 115760, 0, 115840, 0, 115920, 0, 116000, 0, 116080, 0, 116160, 0, 116240, 0, 116320, 0, 116400, 0, 116480, 0, 116560, 0, 116640, 0, 116720, 0, 116800, 0, 116880, 0, 116960, 0, 117040, 0, 117120, 0, 117200, 0, 117280, 0, 117360, 0, 117440, 0, 117520, 0, 117600, 0, 117680, 0, 117760, 0, 117840, 0, 117920, 0, 118000, 0, 118080, 0, 118160, 0, 118240, 0, 118320, 0, 118400, 0, 118480, 0, 118560, 0, 118640, 0, 118720, 0, 118800, 0, 118880, 0, 118960, 0, 119040, 0, 119120, 0, 119200, 0, 119280, 0, 119360, 0, 119440, 0, 119520, 0, 119600, 0, 119680, 0, 119760, 0, 119840, 0, 119920, 0, 120000, 0, 120080, 0, 120160, 0, 120240, 0, 120320, 0, 120400, 0, 120480, 0, 120560, 0, 120640, 0, 120720, 0, 120800, 0, 120880, 0, 120960, 0, 121040, 0, 121120, 0, 121200, 0, 121280, 0, 121360, 0, 121440, 0, 121520, 0, 121600, 0, 121680, 0, 121760, 0, 121840, 0, 121920, 0, 122000, 0, 122080, 0, 122160, 0, 122240, 0, 122320, 0, 122400, 0, 122480, 0, 122560, 0, 122640, 0, 122720, 0, 122800, 0, 122880, 0, 122960, 0, 123040, 0, 123120, 0, 123200, 0, 123280, 0, 123360, 0, 123440, 0, 123520, 0, 123600, 0, 123680, 0, 123760, 0, 123840, 0, 123920, 0, 124000, 0, 124080, 0, 124160, 0, 124240, 0, 124320, 0, 124400, 0, 124480, 0, 124560, 0, 124640, 0, 124720, 0, 124800, 0, 124880, 0, 124960, 0, 125040, 0, 125120, 0, 125200, 0, 125280, 0, 125360, 0, 125440, 0, 125520, 0, 125600, 0, 125680, 0, 125760, 0, 125840, 0, 125920, 0, 126000, 0, 126080, 0, 126160, 0, 126240, 0, 126320, 0, 126400, 0, 126480, 0, 126560, 0, 126640, 0, 126720, 0, 126800, 0, 126880, 0, 126960, 0, 127040, 0, 127120, 0, 127200, 0, 127280, 0, 127360, 0, 127440, 0, 127520, 0, 127600, 0, 127680, 0, 127760, 0, 127840, 0, 127920, 0, 128000, 0, 128080, 0, 128160, 0, 128240, 0, 128320, 0, 128400, 0, 128480, 0, 128560, 0, 128640, 0, 128720, 0, 128800, 0, 128880, 0, 128960, 0, 129040, 0, 129120, 0, 129200, 0, 129280, 0, 129360, 0, 129440, 0, 129520, 0, 129600, 0, 129680, 0, 129760, 0, 129840, 0, 129920, 0, 130000, 0, 130080, 0, 130160, 0, 130240, 0, 130320, 0, 130400, 0, 130480, 0, 130560, 0, 130640, 0, 130720, 0, 130800, 0, 130880, 0, 130960, 0, 131040, 0, 131120, 0, 131200, 0, 131280, 0, 131360, 0, 131440, 0, 131520, 0, 131600, 0, 131680, 0, 131760, 0, 131840, 0, 131920, 0, 132000, 0, 132080, 0, 132160, 0, 132240, 0, 132320, 0, 132400, 0, 132480, 0, 132560, 0, 132640, 0, 132720, 0, 132800, 0, 132880, 0, 132960, 0, 133040, 0, 133120, 0, 133200, 0, 133280, 0, 133360, 0, 133440, 0, 133520, 0, 133600, 0, 133680, 0, 133760, 0, 133840, 0, 133920, 0, 134000, 0, 134080, 0, 134160, 0, 134240, 0, 134320, 0, 134400, 0, 134480, 0, 134560, 0, 134640, 0, 134720, 0, 134800, 0, 134880, 0, 134960, 0, 135040, 0, 135120, 0, 135200, 0, 135280, 0, 135360, 0, 135440, 0, 135520, 0, 135600, 0, 135680, 0, 135760, 0, 135840, 0, 135920, 0, 136000, 0, 136080, 0, 136160, 0, 136240, 0, 136320, 0, 136400, 0, 136480, 0, 136560, 0, 136640, 0, 136720, 0, 136800, 0, 136880, 0, 136960, 0, 137040, 0, 137120, 0, 137200, 0, 137280, 0, 137360, 0, 137440, 0, 137520, 0, 137600, 0, 137680, 0, 137760, 0, 137840, 0, 137920, 0, 138000, 0, 138080, 0, 138160, 0, 138240, 0, 138320, 0, 138400, 0, 138480, 0, 138560, 0, 138640, 0, 138720, 0, 138800, 0, 138880, 0, 138960, 0, 139040, 0, 139120, 0, 139200, 0, 139280, 0, 139360, 0, 139440, 0, 139520, 0, 139600, 0, 139680, 0, 139760, 0, 139840, 0, 139920, 0, 140000, 0, 140080, 0, 140160, 0, 140240, 0, 140320, 0, 140400, 0, 140480, 0, 140560, 0, 140640, 0, 140720, 0, 140800, 0, 140880, 0, 140960, 0, 141040, 0, 141120, 0, 141200, 0, 141280, 0, 141360, 0, 141440, 0, 141520, 0, 141600, 0, 141680, 0, 141760, 0, 141840, 0, 141920, 0, 142000, 0, 142080, 0, 142160, 0, 142240, 0, 142320, 0, 142400, 0, 142480, 0, 142560, 0, 142640, 0, 142720, 0, 142800, 0, 142880, 0, 142960, 0, 143040, 0, 143120, 0, 143200, 0, 143280, 0, 143360, 0, 143440, 0, 143520, 0, 143600, 0, 143680, 0, 143760, 0, 143840, 0, 143920, 0, 144000, 0, 144080, 0, 144160, 0, 144240, 0, 144320, 0, 144400, 0, 144480, 0, 144560, 0, 144640, 0, 144720, 0, 144800, 0, 144880, 0, 144960, 0, 145040, 0, 145120, 0, 145200, 0, 145280, 0, 145360, 0, 145440, 0, 145520, 0, 145600, 0, 145680, 0, 145760, 0, 145840, 0, 145920, 0, 146000, 0, 146080, 0, 146160, 0, 146240, 0, 146320, 0, 146400, 0, 146480, 0, 146560, 0, 146640, 0, 146720, 0, 146800, 0, 146880, 0, 146960, 0, 147040, 0, 147120, 0, 147200, 0, 147280, 0, 147360, 0, 147440, 0, 147520, 0, 147600, 0, 147680, 0, 147760, 0, 147840, 0, 147920, 0, 148000, 0, 148080, 0, 148160, 0, 148240, 0, 148320, 0, 148400, 0, 148480, 0, 148560, 0, 148640, 0, 148720, 0, 148800, 0, 148880, 0, 148960, 0, 149040, 0, 149120, 0, 149200, 0, 149280, 0, 149360, 0, 149440, 0, 149520, 0, 149600, 0, 149680, 0, 149760, 0, 149840, 0, 149920, 0, 150000, 0, 150080, 0, 150160, 0, 150240, 0, 150320, 0, 150400, 0, 150480, 0, 150560, 0, 150640, 0, 150720, 0, 150800, 0, 150880, 0, 150960, 0, 151040, 0, 151120, 0, 151200, 0, 151280, 0, 151360, 0, 151440, 0, 151520, 0, 151600, 0, 151680, 0, 151760, 0, 151840, 0, 151920, 0, 152000, 0, 152080, 0, 152160, 0, 152240, 0, 152320, 0, 152400, 0, 152480, 0, 152560, 0, 152640, 0, 152720, 0, 152800, 0, 152880, 0, 152960, 0, 153040, 0, 153120, 0, 153200, 0, 153280, 0, 153360, 0, 153440, 0, 153520, 0, 153600, 0, 153680, 0, 153760, 0, 153840, 0, 153920, 0, 154000, 0, 154080, 0, 154160, 0, 154240, 0, 154320, 0, 154400, 0, 154480, 0, 154560, 0, 154640, 0, 154720, 0, 154800, 0, 154880, 0, 154960, 0, 155040, 0, 155120, 0, 155200, 0, 155280, 0, 155360, 0, 155440, 0, 155520, 0, 155600, 0, 155680, 0, 155760, 0, 155840, 0, 155920, 0, 156000, 0, 156080, 0, 156160, 0, 156240, 0, 156320, 0, 156400, 0, 156480, 0, 156560, 0, 156640, 0, 156720, 0, 156800, 0, 156880, 0, 156960, 0, 157040, 0, 157120, 0, 157200, 0, 157280, 0, 157360, 0, 157440, 0, 157520, 0, 157600, 0, 157680, 0, 157760, 0, 157840, 0, 157920, 0, 158000, 0, 158080, 0, 158160, 0, 158240, 0, 158320, 0, 158400, 0, 158480, 0, 158560, 0, 158640, 0, 158720, 0, 158800, 0, 158880, 0, 158960, 0, 159040, 0, 159120, 0, 159200, 0, 159280, 0, 159360, 0, 159440, 0, 159520, 0, 159600, 0, 159680, 0, 159760, 0, 159840, 0, 159920, 0, 159996, 0, 160000, 8000, 0, 8000)
script = ExtResource("2_xhucn")

[node name="HighSky" type="Node2D" parent="." unique_id=392308714]
position = Vector2(354, -481)

[node name="LowSky" type="Node2D" parent="." unique_id=1510898323]
position = Vector2(1629, 170)
```

## File: Scenes/trench.tscn
```
[gd_scene format=3 uid="uid://bmnydart7i0r7"]

[ext_resource type="Script" uid="uid://bo4ypw7kpylbu" path="res://Scripts/trench.gd" id="1_yrw1n"]

[sub_resource type="RectangleShape2D" id="RectangleShape2D_uaeut"]
size = Vector2(754.5, 767)

[node name="Node2D" type="Node2D" unique_id=434596820]

[node name="Area2D" type="Area2D" parent="." unique_id=70192278]
script = ExtResource("1_yrw1n")

[node name="CollisionShape2D" type="CollisionShape2D" parent="Area2D" unique_id=632292739]
position = Vector2(1009, 694)
shape = SubResource("RectangleShape2D_uaeut")
```

## File: Scripts/camera_tactical.gd
```
extends Camera2D

@export_category("Panning & Movement")
@export var max_pan_speed: float = 3500.0 
@export var pan_friction: float = 18.0       
@export var edge_margin: float = 200.0 
@export var edge_pan_acceleration: float = 20.0

@export_category("Zooming & 1080p Layout")
@export var zoom_default: float = 0.6        # Zoomed-out view 
@export var zoom_in_level: float = 1.0       # Zoomed-in view 
@export var zoom_speed: float = 0.1          
@export var ui_panel_height: float = 100.0   # 100px UI panel at screen bottom
@export var world_bottom_edge: float = 980.0 # Absolute bottom Y of BottomLane

@export_category("Quick Jumps (Q & E)")
@export var min_x_bound: float = 0.0         # Leftmost map edge
@export var max_x_bound: float = 40000.0     # Rightmost map edge

var current_velocity_x: float = 0.0
var is_initialized: bool = false

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED)
	zoom = Vector2(zoom_in_level, zoom_in_level)
	_align_camera(zoom.x)
	is_initialized = true

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		var target_zoom_val = zoom.x
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			target_zoom_val += zoom_speed
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			target_zoom_val -= zoom_speed
		
		target_zoom_val = clamp(target_zoom_val, zoom_default, zoom_in_level)
		
		if target_zoom_val != zoom.x:
			_zoom_at_cursor(target_zoom_val)

func _zoom_at_cursor(new_zoom_val: float) -> void:
	var viewport_size = get_viewport_rect().size
	var mouse_screen_x = get_viewport().get_mouse_position().x - (viewport_size.x / 2.0)
	var mouse_world_x = global_position.x + (mouse_screen_x / zoom.x)
	
	zoom = Vector2(new_zoom_val, new_zoom_val)
	_align_camera(new_zoom_val)
	
	global_position.x = mouse_world_x - (mouse_screen_x / zoom.x)

func _align_camera(current_zoom: float) -> void:
	var screen_center_to_ui_top = 540.0 - ui_panel_height
	global_position.y = world_bottom_edge - (screen_center_to_ui_top / current_zoom)

func _process(delta: float) -> void:
	if not is_initialized: return

	# --- 1. Q and E QUICK JUMPS (Instant Clean Cut) ---
	if Input.is_key_pressed(KEY_Q):
		global_position.x = min_x_bound
		current_velocity_x = 0.0
		return
	elif Input.is_key_pressed(KEY_E):
		global_position.x = max_x_bound
		current_velocity_x = 0.0
		return

	# --- 2. INSTANT-RESPONSE A / D KEY PANNING ---
	var key_direction = 0.0
	if Input.is_key_pressed(KEY_D):
		key_direction += 1.0
	if Input.is_key_pressed(KEY_A):
		key_direction -= 1.0

	if key_direction != 0.0:
		var target_vel = key_direction * max_pan_speed
		current_velocity_x = lerp(current_velocity_x, target_vel, 25.0 * delta)
	else:
		# --- 3. EDGE PANNING & MOMENTUM SLIDE ---
		var edge_direction = _get_edge_pan_direction()
		if edge_direction != 0.0:
			var target_vel = edge_direction * max_pan_speed
			current_velocity_x = lerp(current_velocity_x, target_vel, edge_pan_acceleration * delta)
		else:
			current_velocity_x = lerp(current_velocity_x, 0.0, pan_friction * delta)

	global_position.x += current_velocity_x * delta

func _get_edge_pan_direction() -> float:
	var mouse_pos = get_viewport().get_mouse_position()
	var screen_size = get_viewport_rect().size
	var safe_margin = max(edge_margin, 1.0)
	
	if mouse_pos.x >= screen_size.x - safe_margin:
		var depth = mouse_pos.x - (screen_size.x - safe_margin)
		return clamp(depth / safe_margin, 0.0, 1.0)
	elif mouse_pos.x <= safe_margin:
		var depth = safe_margin - mouse_pos.x
		return -clamp(depth / safe_margin, 0.0, 1.0)
	
	return 0.0
```

## File: Scripts/unit_data.gd
```
extends Resource
class_name UnitData

enum SpawnFacility { BARRACKS, FACTORY, HANGAR }

@export_category("Identity & Economy")
@export var unit_name: String = "Unit"
@export var scene: PackedScene
@export var cost: int = 100
@export var spawn_facility: SpawnFacility = SpawnFacility.BARRACKS
@export var squad_size: int = 1

@export_category("Combat & Survivability")
@export var max_hp: float = 100.0
@export var armor_thickness_mm: float = 2.0 
@export var weapons: Array[WeaponData] = []

@export_category("Movement")
@export var move_speed: float = 50.0
@export var walk_out_distance: float = 120.0
@export var is_flying: bool = false
@export var is_vehicle: bool = false
@export var weight_tons: float = 28.0
@export var engine_power: float = 400.0
```

## File: Scenes/british_factory.tscn
```
[gd_scene format=3 uid="uid://wv5sw6af01mr"]

[ext_resource type="Texture2D" uid="uid://bpigqeiuy86un" path="res://Assets/factory_british.png" id="1_0vuhr"]
[ext_resource type="Script" uid="uid://e3yujneju6ko" path="res://Scripts/spawner_player.gd" id="2_7a8by"]

[node name="Factory" type="Sprite2D" unique_id=462115179 node_paths=PackedStringArray("ground_lanes", "tank_marker", "plane_marker")]
z_as_relative = false
scale = Vector2(0.5, 0.5)
texture = ExtResource("1_0vuhr")
script = ExtResource("2_7a8by")
ground_lanes = [null, null, null]
tank_marker = NodePath("TankMarker")
plane_marker = NodePath("PlaneMarker")

[node name="PlaneMarker" type="Marker2D" parent="." unique_id=2012376125]
position = Vector2(738.18176, -49.090923)

[node name="TankMarker" type="Marker2D" parent="." unique_id=723914088]
position = Vector2(185.71426, 637.7777)
```

## File: Scripts/autoload_signal_bus.gd
```
extends Node

@warning_ignore("unused_signal")
signal spawn_unit_requested(data: UnitData, is_enemy: bool, lane_name: String)
signal build_trench_requested(click_pos: Vector2, lane: Node2D)
signal artillery_requested(click_pos: Vector2, lane: Node2D)
```

## File: Scripts/destructible_ground.gd
```
@tool
extends Polygon2D
class_name DestructibleGround

@export var map_width: int = 40000

@export var base_ground_level: float = 0.0:
	set(value):
		base_ground_level = value
		if Engine.is_editor_hint():
			_force_rebuild()

@export var lane_thickness: float = 250.0:
	set(value):
		lane_thickness = value
		if Engine.is_editor_hint():
			_force_rebuild()

var height_map: PackedFloat32Array = []
var visual_resolution: int = 20 
var custom_texture_scale: float = 0.25 

# --- CHUNKING OPTIMIZATION ---
var chunk_size_px: int = 2000
var chunks: Array[Polygon2D] = []
var dirty_chunks: Dictionary = {}

func _ready() -> void:
	if not Engine.is_editor_hint():
		_force_rebuild()

func _physics_process(_delta: float) -> void:
	if Engine.is_editor_hint() or dirty_chunks.is_empty(): return 
	
	for chunk_idx in dirty_chunks.keys():
		_update_chunk(chunk_idx)
	dirty_chunks.clear()

func mark_region_dirty(start_x: int, end_x: int) -> void:
	if chunks.is_empty(): return
	var start_chunk = clampi(start_x / chunk_size_px, 0, chunks.size() - 1)
	var end_chunk = clampi(end_x / chunk_size_px, 0, chunks.size() - 1)
	
	for i in range(start_chunk, end_chunk + 1):
		dirty_chunks[i] = true

func blow_crater(hit_x_global: float, radius: int, max_depth: float) -> void:
	var center_x = int(to_local(Vector2(hit_x_global, 0)).x)
	var start_x = maxi(0, center_x - radius)
	var end_x = mini(map_width - 1, center_x + radius)
	
	var max_allowed_y = base_ground_level + lane_thickness - 10.0
	
	for x in range(start_x, end_x):
		var distance = abs(x - center_x)
		var slope_factor = 1.0 - (float(distance) / radius)
		var depth_to_add = (max_depth * slope_factor)
		
		height_map[x] = min(height_map[x] + depth_to_add, max_allowed_y)
			
	mark_region_dirty(start_x, end_x)

# --- TRENCH DIGGING ---
func carve_trench_step(hit_x_global: float, flat_width: int, slope_width: int, trench_depth: float, dig_speed: float) -> bool:
	var center_x = int(to_local(Vector2(hit_x_global, 0)).x)
	var start_x = maxi(0, center_x - flat_width - slope_width)
	var end_x = mini(map_width - 1, center_x + flat_width + slope_width)
	
	var target_floor_y = base_ground_level + trench_depth
	var needs_visual_update = false
	var is_finished = true 
	
	for x in range(start_x, end_x):
		var distance = abs(x - center_x)
		var target_y = base_ground_level
		
		if distance <= flat_width:
			target_y = target_floor_y 
		else:
			var slope_pct = 1.0 - (float(distance - flat_width) / float(slope_width))
			target_y = base_ground_level + (trench_depth * slope_pct)
			
		if height_map[x] < target_y:
			height_map[x] = min(height_map[x] + dig_speed, target_y)
			needs_visual_update = true
			
		if height_map[x] < target_y:
			is_finished = false
			
	if needs_visual_update:
		mark_region_dirty(start_x, end_x)
		
	return is_finished

func _force_rebuild() -> void:
	if height_map.size() != map_width:
		height_map.resize(map_width)
	height_map.fill(base_ground_level) 
	
	if Engine.is_editor_hint():
		_update_main_editor_polygon()
	else:
		self.polygon = PackedVector2Array() 
		for c in chunks:
			if is_instance_valid(c): c.queue_free()
		chunks.clear()
		dirty_chunks.clear()
		
		var num_chunks = ceili(float(map_width) / float(chunk_size_px))
		for i in range(num_chunks):
			var chunk_poly = Polygon2D.new()
			chunk_poly.texture = self.texture
			chunk_poly.texture_repeat = Polygon2D.TEXTURE_REPEAT_ENABLED
			chunk_poly.color = self.color 
			chunk_poly.z_index = self.z_index
			add_child(chunk_poly)
			chunks.append(chunk_poly)
			_update_chunk(i) 

func _update_main_editor_polygon() -> void:
	if height_map.is_empty(): return
	var points = PackedVector2Array()
	var uvs = PackedVector2Array()
	
	for x in range(0, map_width, visual_resolution):
		var current_y = height_map[x]
		var point = Vector2(x, current_y)
		points.append(point)
		uvs.append(point / custom_texture_scale)
		
	var final_point = Vector2(map_width - 1, height_map[map_width - 1])
	points.append(final_point)
	uvs.append(final_point / custom_texture_scale)
		
	var lane_bottom_y = base_ground_level + lane_thickness 
	var bottom_right = Vector2(map_width - 1, lane_bottom_y)
	points.append(bottom_right)
	uvs.append(bottom_right / custom_texture_scale)
	var bottom_left = Vector2(0, lane_bottom_y)
	points.append(bottom_left)
	uvs.append(bottom_left / custom_texture_scale)
	
	self.polygon = points
	self.uv = uvs

func _update_chunk(chunk_idx: int) -> void:
	if chunk_idx < 0 or chunk_idx >= chunks.size(): return
	
	var start_x = chunk_idx * chunk_size_px
	var end_x = mini(start_x + chunk_size_px, map_width - 1)
	
	var point_count = ceili(float(end_x - start_x) / visual_resolution) + 3
	var points = PackedVector2Array()
	var uvs = PackedVector2Array()
	points.resize(point_count)
	uvs.resize(point_count)
	
	var idx = 0
	for x in range(start_x, end_x, visual_resolution):
		var current_y = height_map[x]
		var point = Vector2(x, current_y)
		points[idx] = point
		uvs[idx] = point / custom_texture_scale
		idx += 1
		
	var final_point = Vector2(end_x, height_map[end_x])
	points[idx] = final_point
	uvs[idx] = final_point / custom_texture_scale
	idx += 1
		
	var lane_bottom_y = base_ground_level + lane_thickness 
	var bottom_right = Vector2(end_x, lane_bottom_y)
	points[idx] = bottom_right
	uvs[idx] = bottom_right / custom_texture_scale
	idx += 1
	
	var bottom_left = Vector2(start_x, lane_bottom_y)
	points[idx] = bottom_left
	uvs[idx] = bottom_left / custom_texture_scale
	
	chunks[chunk_idx].polygon = points
	chunks[chunk_idx].uv = uvs

func get_exact_height(local_x: float) -> float:
	if height_map.is_empty(): return base_ground_level
	var clamped_x = clamp(local_x, 0.0, float(map_width - 1))
	var floor_x = int(clamped_x / visual_resolution) * visual_resolution
	var ceil_x = int(min(floor_x + visual_resolution, map_width - 1))
	
	if floor_x == ceil_x: return height_map[floor_x]
	var weight = (clamped_x - float(floor_x)) / float(ceil_x - floor_x)
	return lerp(height_map[floor_x], height_map[ceil_x], weight)

func get_ground_bottom_y(_local_x: float = 0.0) -> float:
	return base_ground_level + lane_thickness

# --- TERRAIN CRUSHING (HEAVY VEHICLE TRACKS) ---
func crush_dirt(hit_x_global: float, crush_amount: float) -> void:
	if crush_amount <= 0.001: return
	var center_x = int(to_local(Vector2(hit_x_global, 0)).x)
	var crush_radius = 12 
	
	var start_x = maxi(0, center_x - crush_radius)
	var end_x = mini(map_width - 1, center_x + crush_radius)
	
	var max_allowed_y = base_ground_level + lane_thickness - 10.0
	var needs_visual_update = false
	
	for x in range(start_x, end_x):
		var distance = abs(x - center_x)
		var pressure_factor = 1.0 - (float(distance) / float(crush_radius))
		var depth_to_add = crush_amount * pressure_factor
		var target_y = min(height_map[x] + depth_to_add, max_allowed_y)
		
		if target_y > height_map[x]:
			height_map[x] = target_y
			needs_visual_update = true
			
	if needs_visual_update:
		mark_region_dirty(start_x, end_x)
```

## File: Scripts/ui_spawn_panel.gd
```
extends CanvasLayer

@export_category("Unit Roster Data")
@export var rifleman_data: UnitData
@export var tank_data: UnitData
@export var biplane_data: UnitData

# UI State Containers (routed through the Control parent node)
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

# State Tracking
enum HUDState { RECRUITMENT, GARRISON }
var current_state: HUDState = HUDState.RECRUITMENT
var current_lane: String = "MID"
var active_selected_trench: Node2D = null

# Cooldown dictionary
var cooldowns: Dictionary = {} 

func _ready() -> void:
	# 1. Bind GameManager for War Bonds updates
	if Engine.is_editor_hint():
		return
	if GameManager:
		GameManager.war_bonds_changed.connect(_on_war_bonds_changed)
		_on_war_bonds_changed(GameManager.war_bonds)
	
	# 2. Bind State A Recruitment Buttons
	if btn_rifleman and rifleman_data:
		btn_rifleman.pressed.connect(_on_spawn_button_pressed.bind(rifleman_data, btn_rifleman))
	if btn_tank and tank_data:
		btn_tank.pressed.connect(_on_spawn_button_pressed.bind(tank_data, btn_tank))
	if btn_plane and biplane_data:
		btn_plane.pressed.connect(_on_spawn_button_pressed.bind(biplane_data, btn_plane))

	# 3. Bind Lane Selector
	if btn_lane_selector:
		btn_lane_selector.pressed.connect(_on_lane_selector_pressed)
		btn_lane_selector.text = "[LANE: " + current_lane + "]"

	# 4. Bind State B Garrison Macro Commands
	if btn_advance:
		btn_advance.pressed.connect(_on_advance_pressed)
	if btn_fall_back:
		btn_fall_back.pressed.connect(_on_fallback_pressed)
	if btn_close_garrison:
		btn_close_garrison.pressed.connect(_switch_to_recruitment_state)

	# 5. Connect World SignalBus Listeners
	if SignalBus:
		if SignalBus.has_signal("trench_selected"):
			SignalBus.trench_selected.connect(_on_trench_selected)
		if SignalBus.has_signal("ground_clicked"):
			SignalBus.ground_clicked.connect(_switch_to_recruitment_state)

	# Initialize default view
	_switch_to_recruitment_state()

func _process(delta: float) -> void:
	# Manage button cooldown timers per frame
	for btn in cooldowns.keys():
		if cooldowns[btn] > 0.0:
			cooldowns[btn] -= delta
			if cooldowns[btn] <= 0.0:
				btn.disabled = false
				cooldowns.erase(btn)

func _on_war_bonds_changed(new_count: int) -> void:
	if label_war_bonds:
		label_war_bonds.text = "War Bonds: " + str(new_count)

func _on_spawn_button_pressed(data: UnitData, button: Button) -> void:
	if GameManager and GameManager.spend_war_bonds(data.cost):
		# Pass unit data, is_enemy (false), and the selected HUD lane
		SignalBus.spawn_unit_requested.emit(data, false, current_lane)
		
		# Apply a 5-second recruitment cooldown on that button
		cooldowns[button] = 5.0
		button.disabled = true
	else:
		print("Not enough War Bonds! Need: ", data.cost)

func _on_lane_selector_pressed() -> void:
	# Cycle through lanes: TOP -> MID -> BOT -> TOP
	if current_lane == "TOP":
		current_lane = "MID"
	elif current_lane == "MID":
		current_lane = "BOT"
	else:
		current_lane = "TOP"
	
	if btn_lane_selector:
		btn_lane_selector.text = "[LANE: " + current_lane + "]"
	
	# Changing lanes overrides and returns you to recruitment mode
	_switch_to_recruitment_state()

func _on_trench_selected(trench_node: Node2D) -> void:
	active_selected_trench = trench_node
	current_state = HUDState.GARRISON
	
	# Cleanly toggle states so they never overlap
	if state_a_recruitment:
		state_a_recruitment.hide()
	if state_b_garrison:
		state_b_garrison.show()
	
	if label_trench_info:
		label_trench_info.text = "[" + current_lane + ": FRONTLINE]"
	if label_garrison_desc:
		# If your trench node has a garrison array, format it here; otherwise show current status
		if trench_node and "current_occupants" in trench_node:
			label_garrison_desc.text = "Occupants: %d / %d" % [trench_node.current_occupants.size(), trench_node.max_garrison]
		else:
			label_garrison_desc.text = "Garrison: Holding Line"

func _switch_to_recruitment_state() -> void:
	current_state = HUDState.RECRUITMENT
	active_selected_trench = null
	
	# Show recruitment, hide garrison
	if state_b_garrison:
		state_b_garrison.hide()
	if state_a_recruitment:
		state_a_recruitment.show()

func _on_advance_pressed() -> void:
	if active_selected_trench and active_selected_trench.has_method("order_advance"):
		active_selected_trench.order_advance()
	print("Whistle blown: ORDER ADVANCE")

func _on_fallback_pressed() -> void:
	if active_selected_trench and active_selected_trench.has_method("order_fallback"):
		active_selected_trench.order_fallback()
	print("Order issued: FALL BACK")
```

## File: Scripts/spawner_player.gd
```
extends Node2D

@export_category("Lanes & Markers")
@export var ground_lanes: Array[Node2D] = []
@export var low_sky_lane: Node2D 
@export var infantry_marker: Marker2D
@export var tank_marker: Marker2D
@export var plane_marker: Marker2D

var ordered_lanes: Array[Node2D] = []
var lane_sub_indexes: Dictionary = {}

func _ready() -> void:
	y_sort_enabled = true 
	for lane in ground_lanes:
		lane.y_sort_enabled = true

	# Sort lanes from screen bottom (largest Y) to screen top (smallest Y)
	# Index 0 = BOT, Index 1 = MID, Index 2 = TOP
	ordered_lanes = ground_lanes.duplicate()
	ordered_lanes.sort_custom(func(a, b): return a.global_position.y > b.global_position.y)

	for i in range(ordered_lanes.size()):
		lane_sub_indexes[i] = 0

	SignalBus.spawn_unit_requested.connect(_on_spawn_unit_requested)

func _on_spawn_unit_requested(unit_data: UnitData, is_enemy_team: bool, target_lane_name: String = "BOT") -> void:
	if not unit_data or not unit_data.scene: return
	if ordered_lanes.is_empty(): return
	
	var spawn_point: Node2D = infantry_marker
	match unit_data.spawn_facility:
		UnitData.SpawnFacility.FACTORY: spawn_point = tank_marker
		UnitData.SpawnFacility.HANGAR: spawn_point = plane_marker

	# 1. Handle Air Units
	if unit_data.is_flying:
		var new_plane = unit_data.scene.instantiate() as BaseUnit
		new_plane.data = unit_data
		new_plane.is_enemy = is_enemy_team
		
		if low_sky_lane:
			low_sky_lane.add_child(new_plane)
			new_plane.global_position = Vector2(spawn_point.global_position.x, low_sky_lane.global_position.y)
		else:
			push_error("Low Sky Lane not assigned in Inspector!")
		return

	# 2. Handle Ground Units & Squads
	var min_y: float = 400.0
	var max_y: float = 990.0 
	
	var base_lane_idx: int = 0
	match target_lane_name:
		"TOP": base_lane_idx = clampi(2, 0, ordered_lanes.size() - 1)
		"MID": base_lane_idx = clampi(1, 0, ordered_lanes.size() - 1)
		"BOT": base_lane_idx = 0
		_: base_lane_idx = 0
	
	var sub_offsets = [30.0, 60.0, 90.0]
	var infantry_y_offset = 0.0
	var assigned_sub_lane = 0
	
	if not unit_data.is_vehicle:
		assigned_sub_lane = lane_sub_indexes.get(base_lane_idx, 0)
		infantry_y_offset = sub_offsets[assigned_sub_lane]
		lane_sub_indexes[base_lane_idx] = (assigned_sub_lane + 1) % 3 
		
	for i in range(unit_data.squad_size):
		var new_unit = unit_data.scene.instantiate() as BaseUnit
		new_unit.data = unit_data
		new_unit.is_enemy = is_enemy_team
		
		var lane_idx = base_lane_idx
		var final_y_offset = infantry_y_offset
		var x_stagger = i * 45.0 * (-1 if is_enemy_team else 1)
		
		if unit_data.is_vehicle:
			final_y_offset = 0.0
			new_unit.is_infantry = false
			if unit_data.squad_size > 1:
				lane_idx = (base_lane_idx + i) % ordered_lanes.size()
				x_stagger = 0.0 
		else:
			new_unit.is_infantry = true
			new_unit.infantry_sub_lane = assigned_sub_lane
			
		var chosen_lane = ordered_lanes[lane_idx]
		new_unit.lane_id = lane_idx 

		# Add child FIRST so global_position resolves relative to viewport
		chosen_lane.add_child(new_unit)

		new_unit.perspective_min_y = min_y
		new_unit.perspective_max_y = max_y
		new_unit.global_position = spawn_point.global_position - Vector2(x_stagger, 0)
		new_unit.start_x = new_unit.global_position.x
		new_unit.start_y_for_scale = new_unit.global_position.y
		new_unit.target_lane_y = chosen_lane.global_position.y + final_y_offset
		new_unit.update_perspective_scale()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		var mouse_pos = get_global_mouse_position()
		var clicked_lane = null
		
		for lane in ground_lanes:
			var ground_node = lane.get_node_or_null("DestructibleGround")
			if ground_node:
				var top_edge = lane.global_position.y + ground_node.base_ground_level
				var bottom_edge = top_edge + ground_node.lane_thickness
				
				if mouse_pos.y >= top_edge and mouse_pos.y <= bottom_edge:
					clicked_lane = lane
					break 
				
		if clicked_lane and clicked_lane.has_node("DestructibleGround"):
			clicked_lane.get_node("DestructibleGround").blow_crater(mouse_pos.x, 120, 40)
```

## File: Units/unit_biplane.tscn
```
[gd_scene format=3 uid="uid://btyrqyd1nqxh4"]

[ext_resource type="Texture2D" uid="uid://bmf87him7ruo0" path="res://Units/unit_biplane.png" id="2_3hadi"]
[ext_resource type="Script" uid="uid://nay6m4usp7i3" path="res://Scripts/unit_base.gd" id="2_c70vm"]

[sub_resource type="RectangleShape2D" id="RectangleShape2D_87ivd"]
size = Vector2(238.5, 110.5)

[node name="Biplane" type="CharacterBody2D" unique_id=1701208706]
collision_layer = 4
script = ExtResource("2_c70vm")

[node name="Sprite2D" type="Sprite2D" parent="." unique_id=2137148591]
scale = Vector2(0.13, 0.13)
texture = ExtResource("2_3hadi")
offset = Vector2(0, -417)

[node name="CollisionShape2D" type="CollisionShape2D" parent="." unique_id=190208181]
position = Vector2(-5, -55)
shape = SubResource("RectangleShape2D_87ivd")
```

## File: Scenes/HUD.tscn
```
[gd_scene format=3 uid="uid://byjlil1ks0v0v"]

[ext_resource type="Script" uid="uid://cxyasqnbcrc40" path="res://Scripts/ui_spawn_panel.gd" id="1_sd512"]
[ext_resource type="Resource" uid="uid://drglq2fftdts2" path="res://Units/british_rifleman_base.tres" id="2_s3jbq"]
[ext_resource type="Resource" uid="uid://dodwi82mr4twc" path="res://Units/british_heavytank_base.tres" id="3_c3eba"]
[ext_resource type="Resource" uid="uid://wxrai30fo7wb" path="res://Units/british_fighterplane_base.tres" id="4_g8s2e"]

[node name="HUD" type="CanvasLayer" unique_id=1251239764]
script = ExtResource("1_sd512")
rifleman_data = ExtResource("2_s3jbq")
tank_data = ExtResource("3_c3eba")
biplane_data = ExtResource("4_g8s2e")

[node name="UI top2" type="Node2D" parent="." unique_id=1042905429]
position = Vector2(0, 980)

[node name="Control" type="Control" parent="." unique_id=1579393373]
custom_minimum_size = Vector2(0, 100)
layout_mode = 3
anchors_preset = 12
anchor_top = 1.0
anchor_right = 1.0
anchor_bottom = 1.0
offset_top = -100.0
grow_horizontal = 2
grow_vertical = 0

[node name="Background" type="ColorRect" parent="Control" unique_id=2070462422]
layout_mode = 1
anchors_preset = 15
anchor_right = 1.0
anchor_bottom = 1.0
grow_horizontal = 2
grow_vertical = 2
color = Color(0.2, 0.2, 0.16, 0.95)

[node name="StateARecruitment" type="HBoxContainer" parent="Control" unique_id=336468350]
layout_mode = 1
anchors_preset = 15
anchor_right = 1.0
anchor_bottom = 1.0
offset_left = 20.0
offset_top = 10.0
offset_right = -20.0
offset_bottom = -10.0
grow_horizontal = 2
grow_vertical = 2
theme_override_constants/separation = 20

[node name="LaneSelectorButton" type="Button" parent="Control/StateARecruitment" unique_id=1025678544]
custom_minimum_size = Vector2(130, 48)
layout_mode = 2
size_flags_vertical = 4
text = "[LANE: MID]"

[node name="WarBondsLabel" type="Label" parent="Control/StateARecruitment" unique_id=49314200]
layout_mode = 2
text = "$1,200 / War Bonds: 62"

[node name="VSeparator" type="VSeparator" parent="Control/StateARecruitment" unique_id=1208080336]
layout_mode = 2

[node name="UnitQueueScroll" type="ScrollContainer" parent="Control/StateARecruitment" unique_id=2104686090]
layout_mode = 2
size_flags_horizontal = 3
size_flags_vertical = 4
vertical_scroll_mode = 0

[node name="UnitQueue" type="HBoxContainer" parent="Control/StateARecruitment/UnitQueueScroll" unique_id=1669957423]
layout_mode = 2
size_flags_horizontal = 3
size_flags_vertical = 4
theme_override_constants/separation = 12

[node name="RiflemanButton" type="Button" parent="Control/StateARecruitment/UnitQueueScroll/UnitQueue" unique_id=1981003162]
custom_minimum_size = Vector2(160, 48)
layout_mode = 2
size_flags_vertical = 4
text = "Rifleman ($100)"

[node name="TankButton" type="Button" parent="Control/StateARecruitment/UnitQueueScroll/UnitQueue" unique_id=1696888547]
custom_minimum_size = Vector2(160, 48)
layout_mode = 2
size_flags_vertical = 4
text = "Mark IV Tank ($250)"

[node name="PlaneButton" type="Button" parent="Control/StateARecruitment/UnitQueueScroll/UnitQueue" unique_id=1083310906]
custom_minimum_size = Vector2(180, 48)
layout_mode = 2
size_flags_vertical = 4
text = "Biplane Support ($120)"

[node name="StateBGarrison" type="HBoxContainer" parent="Control" unique_id=229553386]
visible = false
layout_mode = 1
anchors_preset = 15
anchor_right = 1.0
anchor_bottom = 1.0
offset_left = 20.0
offset_top = 10.0
offset_right = -20.0
offset_bottom = -10.0
grow_horizontal = 2
grow_vertical = 2
theme_override_constants/separation = 30

[node name="LeftColumn" type="VBoxContainer" parent="Control/StateBGarrison" unique_id=1170164465]
layout_mode = 2
size_flags_vertical = 4
alignment = 1

[node name="TrenchInfoLabel" type="Label" parent="Control/StateBGarrison/LeftColumn" unique_id=1588868376]
layout_mode = 2
text = "[MID: FRONTLINE]"

[node name="CloseButton" type="Button" parent="Control/StateBGarrison/LeftColumn" unique_id=1201681337]
custom_minimum_size = Vector2(100, 32)
layout_mode = 2
text = "[X] Close"

[node name="VSeparator1" type="VSeparator" parent="Control/StateBGarrison" unique_id=1165549168]
layout_mode = 2

[node name="MiddleColumn" type="VBoxContainer" parent="Control/StateBGarrison" unique_id=563848199]
layout_mode = 2
size_flags_horizontal = 3
size_flags_vertical = 4
alignment = 1

[node name="GarrisonTitle" type="Label" parent="Control/StateBGarrison/MiddleColumn" unique_id=72060286]
layout_mode = 2
text = "GARRISON:"

[node name="GarrisonDescLabel" type="Label" parent="Control/StateBGarrison/MiddleColumn" unique_id=612828406]
layout_mode = 2
text = "2x Rifle, 1x Mortar"

[node name="VSeparator2" type="VSeparator" parent="Control/StateBGarrison" unique_id=865858825]
layout_mode = 2

[node name="RightColumn" type="HBoxContainer" parent="Control/StateBGarrison" unique_id=549240289]
layout_mode = 2
size_flags_vertical = 4
theme_override_constants/separation = 15
alignment = 1

[node name="AdvanceButton" type="Button" parent="Control/StateBGarrison/RightColumn" unique_id=1623255674]
custom_minimum_size = Vector2(140, 48)
layout_mode = 2
size_flags_vertical = 4
text = "🎺 ADVANCE"

[node name="FallBackButton" type="Button" parent="Control/StateBGarrison/RightColumn" unique_id=742839850]
custom_minimum_size = Vector2(140, 48)
layout_mode = 2
size_flags_vertical = 4
text = "📯 FALL BACK"
```

## File: Scripts/unit_base.gd
```
extends CharacterBody2D
class_name BaseUnit

enum State { ROLLOUT, DIAGONAL_PUSH, LANE_PUSH, ATTACK, MOVE_TO_BUILD, DIGGING, GARRISONED }
enum UnitType { TANK = 10, ARMORED_CAR = 50, INFANTRY = 100 }

@export_category("Unit Data & Configuration")
@export var data: UnitData
@export var unit_type: UnitType = UnitType.TANK
@export var is_infantry: bool = false
@export_range(0, 2) var infantry_sub_lane: int = 0 

var current_hp: float
var is_enemy: bool = false
var move_dir: float = 1.0
var lane_id: int = 0
var current_state: State = State.ROLLOUT

var weapon_cooldowns: Dictionary = {}
var current_target: BaseUnit = null

var target_lane_y: float = 0.0
var target_scale: float = 1.0
var base_scale: float = 1.0
var start_x: float = 0.0
var start_y_for_scale: float = 0.0

var perspective_min_y: float = 400.0
var perspective_max_y: float = 990.0
@export var diagonal_angle_degrees: float = 30.0

static var global_spawn_counter: int = 0
var assigned_tie_breaker: int = 0

var is_sapper: bool = false
var build_target_x: float = 0.0
var built_trench: Node2D = null

var ground_node: Polygon2D = null
var search_timer: float = 0.0

@onready var sprite = $Sprite2D
var motor: VehiclePhysics

func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	current_hp = data.max_hp if data else 100.0
	start_x = global_position.x
	start_y_for_scale = global_position.y

	global_spawn_counter = (global_spawn_counter + 1) % 40
	assigned_tie_breaker = global_spawn_counter
	z_index = (200 + (infantry_sub_lane * 50) if is_infantry else int(unit_type)) + assigned_tie_breaker

	if sprite: 
		base_scale = abs(sprite.scale.x)
		update_perspective_scale()
		
	move_dir = -1.0 if is_enemy else 1.0
	add_to_group("enemy_units" if is_enemy else "player_units")

	if data:
		for weapon in data.weapons:
			weapon_cooldowns[weapon] = 0.0
		
	if is_sapper:
		current_state = State.MOVE_TO_BUILD
		
	if data and (data.is_vehicle or is_sapper):
		var parent_lane = get_parent()
		if parent_lane and parent_lane.has_node("DestructibleGround"):
			ground_node = parent_lane.get_node("DestructibleGround")
			
	# Connect Physics Component if this is a vehicle
	motor = get_node_or_null("VehiclePhysics")
	if motor:
		motor.setup(self, sprite, ground_node)

func update_perspective_scale() -> void:
	if not sprite: return
	var weight = clamp((global_position.y - perspective_min_y) / (perspective_max_y - perspective_min_y), 0.0, 1.0)
	target_scale = base_scale * lerp(0.70, 1.00, weight)
	_set_sprite_scale(target_scale)

func _set_sprite_scale(s: float) -> void:
	if not sprite: return
	sprite.scale = Vector2(s, s)
	if sprite is Sprite2D or sprite is AnimatedSprite2D:
		sprite.flip_h = is_enemy

func take_damage(amount: float, pen_mm: float, is_vital: bool) -> void:
	var armor = data.armor_thickness_mm if data else 0.0
	var actual_damage = CombatResolver.calculate_damage(amount, pen_mm, armor, is_vital)
	
	if current_state == State.GARRISONED: actual_damage *= 0.5
		
	if actual_damage > 0:
		current_hp -= actual_damage
		if sprite:
			sprite.modulate = Color.RED
			get_tree().create_timer(0.1).timeout.connect(func(): if is_instance_valid(sprite): sprite.modulate = Color.WHITE)
	if current_hp <= 0:
		queue_free()

func _find_target() -> void:
	if not data: return
	var enemy_group = "player_units" if is_enemy else "enemy_units"
	var closest_enemy: BaseUnit = null
	var max_range: float = 0.0
	for w in data.weapons:
		if w.attack_range > max_range: max_range = w.attack_range
		
	var closest_dist: float = max_range
	for enemy in get_tree().get_nodes_in_group(enemy_group):
		if not is_instance_valid(enemy) or enemy.is_queued_for_deletion(): continue
		if enemy.data.is_flying != self.data.is_flying: continue 
		if not data.is_flying and enemy.lane_id != self.lane_id: continue 
			
		var dist_in_front = (enemy.global_position.x - global_position.x) * move_dir
		if dist_in_front > 0.0 and dist_in_front <= closest_dist:
			closest_dist = dist_in_front
			closest_enemy = enemy
	current_target = closest_enemy

func _fire_weapons() -> void:
	if not data or not is_instance_valid(current_target): return
	var dist = abs(current_target.global_position.x - global_position.x)
	var is_moving = (current_state != State.ATTACK and current_state != State.GARRISONED)
	
	for weapon in data.weapons:
		if weapon_cooldowns[weapon] <= 0.0 and dist <= weapon.attack_range:
			weapon_cooldowns[weapon] = weapon.fire_rate
			var hit_chance = weapon.base_accuracy
			if is_moving: hit_chance -= weapon.moving_accuracy_penalty
			var dice_roll = randf()
			var is_hit = dice_roll <= hit_chance
			
			_spawn_tracer(current_target, is_hit)
			if is_hit:
				current_target.take_damage(weapon.damage, weapon.penetration_mm, dice_roll <= weapon.vital_hit_chance)

func _spawn_tracer(target: BaseUnit, is_hit: bool) -> void:
	var tracer = Line2D.new()
	tracer.width = 1.0
	tracer.default_color = Color(1.0, 0.9, 0.5, 0.8)
	var start_pos = global_position + Vector2(10 * move_dir, -10)
	var end_pos = target.global_position + Vector2(0, -10)
	
	if not is_hit:
		end_pos += Vector2(randf_range(20.0, 50.0) * move_dir, randf_range(-40.0, 40.0))
		
	tracer.add_point(start_pos)
	tracer.add_point(end_pos)
	get_parent().add_child(tracer)
	var tween = create_tween()
	tween.tween_property(tracer, "modulate:a", 0.0, 0.1)
	tween.tween_callback(tracer.queue_free)

func _physics_process(delta: float) -> void:
	if not data: return
	if search_timer > 0.0: search_timer -= delta
	for weapon in weapon_cooldowns.keys():
		if weapon_cooldowns[weapon] > 0.0: weapon_cooldowns[weapon] -= delta

	if data.is_flying:
		global_position.x += (data.move_speed * move_dir) * delta
		return 

	if is_instance_valid(current_target) and current_target.is_queued_for_deletion():
		current_target = null

	if current_state in [State.LANE_PUSH, State.GARRISONED]:
		if not is_instance_valid(current_target):
			if search_timer <= 0.0:
				_find_target()
				search_timer = 0.25 
		else:
			if current_state != State.GARRISONED: current_state = State.ATTACK 

	if current_state == State.ATTACK:
		if not is_instance_valid(current_target):
			current_state = State.LANE_PUSH
		else:
			var max_range: float = 0.0
			for w in data.weapons:
				if w.attack_range > max_range: max_range = w.attack_range
			var dist = (current_target.global_position.x - global_position.x) * move_dir
			if dist < 0.0 or dist > max_range:
				current_target = null
				current_state = State.LANE_PUSH
			else:
				_fire_weapons()

	match current_state:
		State.ROLLOUT:
			velocity = Vector2(data.move_speed * move_dir, 0)
			update_perspective_scale()
			
			var rollout_complete: bool = false
			if not is_enemy and global_position.x >= start_x + data.walk_out_distance: rollout_complete = true
			elif is_enemy and global_position.x <= start_x - data.walk_out_distance: rollout_complete = true

			if rollout_complete:
				start_y_for_scale = global_position.y
				if is_sapper: current_state = State.MOVE_TO_BUILD
				elif abs(target_lane_y - global_position.y) <= 12.0:
					global_position.y = target_lane_y
					update_perspective_scale()
					current_state = State.LANE_PUSH
				else: current_state = State.DIAGONAL_PUSH
				
		State.DIAGONAL_PUSH:
			var y_diff = target_lane_y - global_position.y
			if abs(y_diff) <= 3.0:
				global_position.y = target_lane_y
				update_perspective_scale()
				current_state = State.LANE_PUSH
			else:
				var rad = deg_to_rad(diagonal_angle_degrees)
				velocity = Vector2(cos(rad) * move_dir, sin(rad) * sign(y_diff)).normalized() * data.move_speed
				update_perspective_scale()
				
		State.LANE_PUSH:
			if motor:
				update_perspective_scale()
			else:
				velocity = Vector2(data.move_speed * move_dir, 0)
				update_perspective_scale()
				if sprite is AnimatedSprite2D and sprite.animation != "walk": sprite.play("walk")
			if is_instance_valid(current_target): _fire_weapons()
				
		State.ATTACK:
			velocity = Vector2.ZERO 
			if sprite is AnimatedSprite2D and sprite.animation != "aim": sprite.play("aim")

		State.MOVE_TO_BUILD:
			velocity = Vector2(data.move_speed * move_dir, 0)
			update_perspective_scale()
			if sprite is AnimatedSprite2D and sprite.animation != "walk": sprite.play("walk")
			if search_timer <= 0.0:
				_find_target()
				search_timer = 0.25 
			if is_instance_valid(current_target): _fire_weapons()
				
			var dist_to_target = (build_target_x - global_position.x) * move_dir
			if dist_to_target <= 5.0:
				current_state = State.DIGGING
				if sprite is AnimatedSprite2D: sprite.play("dig")
				
		State.DIGGING:
			velocity = Vector2.ZERO
			if is_instance_valid(ground_node):
				var flat_w = int(30 * target_scale); var slope_w = int(20 * target_scale)
				var depth = 40.0 * target_scale; var dig_spd = 20.0 * target_scale * delta
				var is_done = ground_node.carve_trench_step(global_position.x, flat_w, slope_w, depth, dig_spd)
				if built_trench: built_trench.modulate.a = min(built_trench.modulate.a + (1.5 * delta), 1.0)
				if is_done: current_state = State.GARRISONED
					
		State.GARRISONED:
			velocity = Vector2.ZERO
			if is_instance_valid(current_target): 
				_fire_weapons()
				if sprite is AnimatedSprite2D and sprite.animation != "aim": sprite.play("aim")
			else:
				if sprite is AnimatedSprite2D and sprite.animation != "idle": sprite.play("idle")

	# Delegate motion to physics component if it exists
	if motor and current_state in [State.LANE_PUSH, State.ATTACK]:
		motor.apply_physics(delta, current_state == State.LANE_PUSH)
	else:
		move_and_slide()
```

## File: Units/unit_rifleman.tscn
```
[gd_scene format=3 uid="uid://qw5uyunj3o2f"]

[ext_resource type="Script" uid="uid://nay6m4usp7i3" path="res://Scripts/unit_base.gd" id="1_k0k2g"]
[ext_resource type="Texture2D" uid="uid://4ejf41mgvfix" path="res://Units/anim_unit_british_rifleman_base_aim.png" id="2_k0k2g"]
[ext_resource type="Texture2D" uid="uid://q7m4facasuam" path="res://Units/anim_unit_british_rifleman_base_walk.png" id="3_h3osf"]

[sub_resource type="SpriteFrames" id="SpriteFrames_t3uvl"]
animations = [{
"frames": [{
"duration": 1.0,
"texture": ExtResource("2_k0k2g")
}],
"loop": 1,
"name": &"aim",
"speed": 5.0
}, {
"frames": [{
"duration": 1.0,
"texture": ExtResource("3_h3osf")
}],
"loop": 1,
"name": &"walk",
"speed": 5.0
}]

[sub_resource type="CapsuleShape2D" id="CapsuleShape2D_8swxs"]
radius = 28.0
height = 148.0

[node name="Soldier" type="CharacterBody2D" unique_id=1497413185]
collision_layer = 2
script = ExtResource("1_k0k2g")

[node name="Sprite2D" type="AnimatedSprite2D" parent="." unique_id=786232574]
scale = Vector2(0.5, 0.5)
sprite_frames = SubResource("SpriteFrames_t3uvl")
animation = &"aim"
offset = Vector2(0.5, -150)

[node name="CollisionShape2D" type="CollisionShape2D" parent="." unique_id=243647102]
position = Vector2(-27, -74)
shape = SubResource("CapsuleShape2D_8swxs")
```

## File: project.godot
```
; Engine configuration file.
; It's best edited using the editor UI and not directly,
; since the parameters that go here are not all obvious.
;
; Format:
;   [section] ; section goes between []
;   param=value ; assign values to parameters

config_version=5

[application]

config/name="Bayonets & Biplanes"
run/main_scene="uid://buiaupgdov2rt"
config/features=PackedStringArray("4.7", "Mobile")

[autoload]

GameManager="*uid://bhi7u66svq500"
SignalBus="*uid://c1k5rbpxf1kua"
CombatResolver="*uid://ckyhagkrij0ml"

[display]

window/size/viewport_width=1920
window/size/viewport_height=1080
window/stretch/mode="canvas_items"
window/stretch/aspect="expand"

[editor]

version_control/autoload_on_startup=true

[importer_defaults]

texture={
"compress/channel_pack": 0,
"compress/hdr_compression": 1,
"compress/high_quality": false,
"compress/lossy_quality": 0.7,
"compress/mode": 0,
"compress/normal_map": 0,
"compress/rdo_quality_loss": 0.0,
"compress/uastc_level": 0,
"detect_3d/compress_to": 1,
"mipmaps/generate": true,
"mipmaps/limit": -1,
"process/channel_remap/alpha": 3,
"process/channel_remap/blue": 2,
"process/channel_remap/green": 1,
"process/channel_remap/red": 0,
"process/fix_alpha_border": true,
"process/hdr_as_srgb": false,
"process/hdr_clamp_exposure": false,
"process/normal_map_invert_y": false,
"process/premult_alpha": false,
"process/size_limit": 0,
"roughness/mode": 0,
"roughness/src_normal": ""
}

[layer_names]

2d_render/layer_1="GroundUnits"
2d_render/layer_2="AirUnits"
2d_render/layer_3="Enemies"

[physics]

3d/physics_engine="Jolt Physics"

[rendering]

textures/canvas_textures/default_texture_filter=2
rendering_device/driver.windows="d3d12"
renderer/rendering_method="mobile"
```

## File: Units/unit_mark1_tank.tscn
```
[gd_scene format=3 uid="uid://bfx6456gepaec"]

[ext_resource type="Script" uid="uid://nay6m4usp7i3" path="res://Scripts/unit_base.gd" id="1_c6epr"]
[ext_resource type="Texture2D" uid="uid://hkr0t4h06ao8" path="res://Units/unit_british_tank_base.png" id="2_c6epr"]
[ext_resource type="Script" uid="uid://dlqoma7xy1ij0" path="res://Scripts/vehicle_physics.gd" id="2_qxvuf"]

[sub_resource type="RectangleShape2D" id="RectangleShape2D_uaeut"]
size = Vector2(767, 183)

[node name="Tank" type="CharacterBody2D" unique_id=112666923]
collision_layer = 2
script = ExtResource("1_c6epr")

[node name="VehiclePhysics" type="Node" parent="." unique_id=522699722]
script = ExtResource("2_qxvuf")

[node name="Sprite2D" type="Sprite2D" parent="." unique_id=437064525]
scale = Vector2(0.5, 0.5)
texture = ExtResource("2_c6epr")
offset = Vector2(-150, -200)

[node name="TrackShape" type="CollisionPolygon2D" parent="Sprite2D" unique_id=604612714]
position = Vector2(40, -186)
polygon = PackedVector2Array(-400, -112, -420, -100, -446, -82, -472, -64, -496, -46, -520, -30, -544, -12, -568, 6, -592, 26, -602, 46, -608, 66, -608, 86, -594, 112, -566, 130, -536, 138, -506, 142, -478, 146, -448, 150, -416, 154, -388, 156, -360, 160, -328, 164, -298, 168, -270, 170, -236, 172, -206, 172, -176, 174, -144, 174, -112, 174, -82, 174, -50, 174, -20, 174, 12, 174, 42, 174, 74, 174, 106, 172, 138, 170, 172, 164, 204, 156, 236, 148, 266, 138, 298, 126, 326, 112, 356, 98, 382, 82, 408, 68, 438, 50, 468, 32, 494, 14, 522, -4, 548, -22, 566, -48, 568, -82, 552, -110, 526, -128, 492, -134, 462, -138, 428, -144, 398, -148, 366, -152, 338, -156, 306, -160, 276, -164, 244, -168, 212, -172, 182, -172, 152, -172, 122, -172, 88, -172, 58, -172, 24, -172, -8, -172, -38, -172, -70, -172, -100, -172, -130, -172, -164, -172, -192, -168, -224, -164, -256, -158, -286, -152, -314, -144, -344, -134, -372, -126)

[node name="CollisionShape2D" type="CollisionShape2D" parent="Sprite2D" unique_id=282502782]
position = Vector2(-154, -188)
scale = Vector2(2, 2)
shape = SubResource("RectangleShape2D_uaeut")
```

## File: Scenes/battlefield.tscn
```
[gd_scene format=3 uid="uid://buiaupgdov2rt"]

[ext_resource type="PackedScene" uid="uid://co5om32rq3ld2" path="res://Scenes/sky_day.tscn" id="1_k53ln"]
[ext_resource type="PackedScene" uid="uid://dwukwcjpnfk52" path="res://Scenes/town_backdrop.tscn" id="2_fc4l0"]
[ext_resource type="Script" uid="uid://cwd6xiasx3g25" path="res://Scripts/camera_tactical.gd" id="3_tkjg1"]
[ext_resource type="Script" uid="uid://e3yujneju6ko" path="res://Scripts/spawner_player.gd" id="3_vsh2u"]
[ext_resource type="PackedScene" uid="uid://wv5sw6af01mr" path="res://Scenes/british_factory.tscn" id="6_k53ln"]
[ext_resource type="PackedScene" uid="uid://bucr1vu21msgf" path="res://Scenes/british_barracks.tscn" id="7_uwhxi"]
[ext_resource type="PackedScene" uid="uid://byjlil1ks0v0v" path="res://Scenes/HUD.tscn" id="7_xr3kp"]
[ext_resource type="PackedScene" uid="uid://dwrbl01kov4vl" path="res://Scenes/german_factory.tscn" id="8_xr3kp"]
[ext_resource type="Texture2D" uid="uid://cts2xi7m5hg86" path="res://Assets/toplane_mud.png" id="9_100r8"]
[ext_resource type="PackedScene" uid="uid://b6cm8nqyp6odk" path="res://Scenes/lanes.tscn" id="9_ssrdg"]
[ext_resource type="PackedScene" uid="uid://l8ww7t5oq1s5" path="res://Scenes/german_barracks.tscn" id="9_y3su5"]
[ext_resource type="Texture2D" uid="uid://chlt27iap4c36" path="res://Assets/middlelane_mud.png" id="10_7whru"]

[sub_resource type="Gradient" id="Gradient_100r8"]
colors = PackedColorArray(0.35003132, 0.69721234, 0.9999984, 1, 0.68235296, 1, 1, 1)

[sub_resource type="GradientTexture2D" id="GradientTexture2D_uaeut"]
gradient = SubResource("Gradient_100r8")
width = 256
height = 256
fill_to = Vector2(0, 1)

[node name="Battlefield" type="Node2D" unique_id=1725853040 node_paths=PackedStringArray("ground_lanes", "low_sky_lane", "infantry_marker", "tank_marker", "plane_marker")]
script = ExtResource("3_vsh2u")
ground_lanes = [NodePath("Lanes/TopLane"), NodePath("Lanes/MiddleLane"), NodePath("Lanes/BottomLane")]
low_sky_lane = NodePath("Lanes/LowSky")
infantry_marker = NodePath("british_barracks/InfantryMarker")
tank_marker = NodePath("british_factory/TankMarker")
plane_marker = NodePath("british_factory/PlaneMarker")

[node name="Camera2D" type="Camera2D" parent="." unique_id=1640978505]
position = Vector2(960, 540)
limit_left = 0
limit_top = -1500
limit_right = 30000
limit_bottom = 1400
limit_smoothed = true
editor_draw_limits = true
script = ExtResource("3_tkjg1")

[node name="HUD" parent="." unique_id=1251239764 instance=ExtResource("7_xr3kp")]

[node name="sky_day" parent="." unique_id=712210724 instance=ExtResource("1_k53ln")]
layer = -10
scroll_ignore_camera_zoom = false

[node name="ParallaxLayer" parent="sky_day" index="0" unique_id=2055026763]
z_index = -10
motion_scale = Vector2(0.1, 1)

[node name="TextureRect" type="TextureRect" parent="sky_day/ParallaxLayer" index="0" unique_id=195787237]
anchors_preset = 15
anchor_right = 1.0
anchor_bottom = 1.0
offset_top = -1080.0
offset_right = 3840.0
offset_bottom = 333.0
grow_horizontal = 2
grow_vertical = 2
texture = SubResource("GradientTexture2D_uaeut")
expand_mode = 1

[node name="town_backdrop" parent="." unique_id=13792386 instance=ExtResource("2_fc4l0")]

[node name="Lanes" parent="." unique_id=504141385 instance=ExtResource("9_ssrdg")]

[node name="TopLane" parent="Lanes" index="0" unique_id=1733376067]
position = Vector2(0, 300)

[node name="DestructibleGround" parent="Lanes/TopLane" index="0" unique_id=1914918220]
color = Color(1, 1, 1, 1)
texture = ExtResource("10_7whru")
polygon = PackedVector2Array(0, 0, 20, 0, 40, 0, 60, 0, 80, 0, 100, 0, 120, 0, 140, 0, 160, 0, 180, 0, 200, 0, 220, 0, 240, 0, 260, 0, 280, 0, 300, 0, 320, 0, 340, 0, 360, 0, 380, 0, 400, 0, 420, 0, 440, 0, 460, 0, 480, 0, 500, 0, 520, 0, 540, 0, 560, 0, 580, 0, 600, 0, 620, 0, 640, 0, 660, 0, 680, 0, 700, 0, 720, 0, 740, 0, 760, 0, 780, 0, 800, 0, 820, 0, 840, 0, 860, 0, 880, 0, 900, 0, 920, 0, 940, 0, 960, 0, 980, 0, 1000, 0, 1020, 0, 1040, 0, 1060, 0, 1080, 0, 1100, 0, 1120, 0, 1140, 0, 1160, 0, 1180, 0, 1200, 0, 1220, 0, 1240, 0, 1260, 0, 1280, 0, 1300, 0, 1320, 0, 1340, 0, 1360, 0, 1380, 0, 1400, 0, 1420, 0, 1440, 0, 1460, 0, 1480, 0, 1500, 0, 1520, 0, 1540, 0, 1560, 0, 1580, 0, 1600, 0, 1620, 0, 1640, 0, 1660, 0, 1680, 0, 1700, 0, 1720, 0, 1740, 0, 1760, 0, 1780, 0, 1800, 0, 1820, 0, 1840, 0, 1860, 0, 1880, 0, 1900, 0, 1920, 0, 1940, 0, 1960, 0, 1980, 0, 2000, 0, 2020, 0, 2040, 0, 2060, 0, 2080, 0, 2100, 0, 2120, 0, 2140, 0, 2160, 0, 2180, 0, 2200, 0, 2220, 0, 2240, 0, 2260, 0, 2280, 0, 2300, 0, 2320, 0, 2340, 0, 2360, 0, 2380, 0, 2400, 0, 2420, 0, 2440, 0, 2460, 0, 2480, 0, 2500, 0, 2520, 0, 2540, 0, 2560, 0, 2580, 0, 2600, 0, 2620, 0, 2640, 0, 2660, 0, 2680, 0, 2700, 0, 2720, 0, 2740, 0, 2760, 0, 2780, 0, 2800, 0, 2820, 0, 2840, 0, 2860, 0, 2880, 0, 2900, 0, 2920, 0, 2940, 0, 2960, 0, 2980, 0, 3000, 0, 3020, 0, 3040, 0, 3060, 0, 3080, 0, 3100, 0, 3120, 0, 3140, 0, 3160, 0, 3180, 0, 3200, 0, 3220, 0, 3240, 0, 3260, 0, 3280, 0, 3300, 0, 3320, 0, 3340, 0, 3360, 0, 3380, 0, 3400, 0, 3420, 0, 3440, 0, 3460, 0, 3480, 0, 3500, 0, 3520, 0, 3540, 0, 3560, 0, 3580, 0, 3600, 0, 3620, 0, 3640, 0, 3660, 0, 3680, 0, 3700, 0, 3720, 0, 3740, 0, 3760, 0, 3780, 0, 3800, 0, 3820, 0, 3840, 0, 3860, 0, 3880, 0, 3900, 0, 3920, 0, 3940, 0, 3960, 0, 3980, 0, 4000, 0, 4020, 0, 4040, 0, 4060, 0, 4080, 0, 4100, 0, 4120, 0, 4140, 0, 4160, 0, 4180, 0, 4200, 0, 4220, 0, 4240, 0, 4260, 0, 4280, 0, 4300, 0, 4320, 0, 4340, 0, 4360, 0, 4380, 0, 4400, 0, 4420, 0, 4440, 0, 4460, 0, 4480, 0, 4500, 0, 4520, 0, 4540, 0, 4560, 0, 4580, 0, 4600, 0, 4620, 0, 4640, 0, 4660, 0, 4680, 0, 4700, 0, 4720, 0, 4740, 0, 4760, 0, 4780, 0, 4800, 0, 4820, 0, 4840, 0, 4860, 0, 4880, 0, 4900, 0, 4920, 0, 4940, 0, 4960, 0, 4980, 0, 5000, 0, 5020, 0, 5040, 0, 5060, 0, 5080, 0, 5100, 0, 5120, 0, 5140, 0, 5160, 0, 5180, 0, 5200, 0, 5220, 0, 5240, 0, 5260, 0, 5280, 0, 5300, 0, 5320, 0, 5340, 0, 5360, 0, 5380, 0, 5400, 0, 5420, 0, 5440, 0, 5460, 0, 5480, 0, 5500, 0, 5520, 0, 5540, 0, 5560, 0, 5580, 0, 5600, 0, 5620, 0, 5640, 0, 5660, 0, 5680, 0, 5700, 0, 5720, 0, 5740, 0, 5760, 0, 5780, 0, 5800, 0, 5820, 0, 5840, 0, 5860, 0, 5880, 0, 5900, 0, 5920, 0, 5940, 0, 5960, 0, 5980, 0, 6000, 0, 6020, 0, 6040, 0, 6060, 0, 6080, 0, 6100, 0, 6120, 0, 6140, 0, 6160, 0, 6180, 0, 6200, 0, 6220, 0, 6240, 0, 6260, 0, 6280, 0, 6300, 0, 6320, 0, 6340, 0, 6360, 0, 6380, 0, 6400, 0, 6420, 0, 6440, 0, 6460, 0, 6480, 0, 6500, 0, 6520, 0, 6540, 0, 6560, 0, 6580, 0, 6600, 0, 6620, 0, 6640, 0, 6660, 0, 6680, 0, 6700, 0, 6720, 0, 6740, 0, 6760, 0, 6780, 0, 6800, 0, 6820, 0, 6840, 0, 6860, 0, 6880, 0, 6900, 0, 6920, 0, 6940, 0, 6960, 0, 6980, 0, 7000, 0, 7020, 0, 7040, 0, 7060, 0, 7080, 0, 7100, 0, 7120, 0, 7140, 0, 7160, 0, 7180, 0, 7200, 0, 7220, 0, 7240, 0, 7260, 0, 7280, 0, 7300, 0, 7320, 0, 7340, 0, 7360, 0, 7380, 0, 7400, 0, 7420, 0, 7440, 0, 7460, 0, 7480, 0, 7500, 0, 7520, 0, 7540, 0, 7560, 0, 7580, 0, 7600, 0, 7620, 0, 7640, 0, 7660, 0, 7680, 0, 7700, 0, 7720, 0, 7740, 0, 7760, 0, 7780, 0, 7800, 0, 7820, 0, 7840, 0, 7860, 0, 7880, 0, 7900, 0, 7920, 0, 7940, 0, 7960, 0, 7980, 0, 8000, 0, 8020, 0, 8040, 0, 8060, 0, 8080, 0, 8100, 0, 8120, 0, 8140, 0, 8160, 0, 8180, 0, 8200, 0, 8220, 0, 8240, 0, 8260, 0, 8280, 0, 8300, 0, 8320, 0, 8340, 0, 8360, 0, 8380, 0, 8400, 0, 8420, 0, 8440, 0, 8460, 0, 8480, 0, 8500, 0, 8520, 0, 8540, 0, 8560, 0, 8580, 0, 8600, 0, 8620, 0, 8640, 0, 8660, 0, 8680, 0, 8700, 0, 8720, 0, 8740, 0, 8760, 0, 8780, 0, 8800, 0, 8820, 0, 8840, 0, 8860, 0, 8880, 0, 8900, 0, 8920, 0, 8940, 0, 8960, 0, 8980, 0, 9000, 0, 9020, 0, 9040, 0, 9060, 0, 9080, 0, 9100, 0, 9120, 0, 9140, 0, 9160, 0, 9180, 0, 9200, 0, 9220, 0, 9240, 0, 9260, 0, 9280, 0, 9300, 0, 9320, 0, 9340, 0, 9360, 0, 9380, 0, 9400, 0, 9420, 0, 9440, 0, 9460, 0, 9480, 0, 9500, 0, 9520, 0, 9540, 0, 9560, 0, 9580, 0, 9600, 0, 9620, 0, 9640, 0, 9660, 0, 9680, 0, 9700, 0, 9720, 0, 9740, 0, 9760, 0, 9780, 0, 9800, 0, 9820, 0, 9840, 0, 9860, 0, 9880, 0, 9900, 0, 9920, 0, 9940, 0, 9960, 0, 9980, 0, 10000, 0, 10020, 0, 10040, 0, 10060, 0, 10080, 0, 10100, 0, 10120, 0, 10140, 0, 10160, 0, 10180, 0, 10200, 0, 10220, 0, 10240, 0, 10260, 0, 10280, 0, 10300, 0, 10320, 0, 10340, 0, 10360, 0, 10380, 0, 10400, 0, 10420, 0, 10440, 0, 10460, 0, 10480, 0, 10500, 0, 10520, 0, 10540, 0, 10560, 0, 10580, 0, 10600, 0, 10620, 0, 10640, 0, 10660, 0, 10680, 0, 10700, 0, 10720, 0, 10740, 0, 10760, 0, 10780, 0, 10800, 0, 10820, 0, 10840, 0, 10860, 0, 10880, 0, 10900, 0, 10920, 0, 10940, 0, 10960, 0, 10980, 0, 11000, 0, 11020, 0, 11040, 0, 11060, 0, 11080, 0, 11100, 0, 11120, 0, 11140, 0, 11160, 0, 11180, 0, 11200, 0, 11220, 0, 11240, 0, 11260, 0, 11280, 0, 11300, 0, 11320, 0, 11340, 0, 11360, 0, 11380, 0, 11400, 0, 11420, 0, 11440, 0, 11460, 0, 11480, 0, 11500, 0, 11520, 0, 11540, 0, 11560, 0, 11580, 0, 11600, 0, 11620, 0, 11640, 0, 11660, 0, 11680, 0, 11700, 0, 11720, 0, 11740, 0, 11760, 0, 11780, 0, 11800, 0, 11820, 0, 11840, 0, 11860, 0, 11880, 0, 11900, 0, 11920, 0, 11940, 0, 11960, 0, 11980, 0, 12000, 0, 12020, 0, 12040, 0, 12060, 0, 12080, 0, 12100, 0, 12120, 0, 12140, 0, 12160, 0, 12180, 0, 12200, 0, 12220, 0, 12240, 0, 12260, 0, 12280, 0, 12300, 0, 12320, 0, 12340, 0, 12360, 0, 12380, 0, 12400, 0, 12420, 0, 12440, 0, 12460, 0, 12480, 0, 12500, 0, 12520, 0, 12540, 0, 12560, 0, 12580, 0, 12600, 0, 12620, 0, 12640, 0, 12660, 0, 12680, 0, 12700, 0, 12720, 0, 12740, 0, 12760, 0, 12780, 0, 12800, 0, 12820, 0, 12840, 0, 12860, 0, 12880, 0, 12900, 0, 12920, 0, 12940, 0, 12960, 0, 12980, 0, 13000, 0, 13020, 0, 13040, 0, 13060, 0, 13080, 0, 13100, 0, 13120, 0, 13140, 0, 13160, 0, 13180, 0, 13200, 0, 13220, 0, 13240, 0, 13260, 0, 13280, 0, 13300, 0, 13320, 0, 13340, 0, 13360, 0, 13380, 0, 13400, 0, 13420, 0, 13440, 0, 13460, 0, 13480, 0, 13500, 0, 13520, 0, 13540, 0, 13560, 0, 13580, 0, 13600, 0, 13620, 0, 13640, 0, 13660, 0, 13680, 0, 13700, 0, 13720, 0, 13740, 0, 13760, 0, 13780, 0, 13800, 0, 13820, 0, 13840, 0, 13860, 0, 13880, 0, 13900, 0, 13920, 0, 13940, 0, 13960, 0, 13980, 0, 14000, 0, 14020, 0, 14040, 0, 14060, 0, 14080, 0, 14100, 0, 14120, 0, 14140, 0, 14160, 0, 14180, 0, 14200, 0, 14220, 0, 14240, 0, 14260, 0, 14280, 0, 14300, 0, 14320, 0, 14340, 0, 14360, 0, 14380, 0, 14400, 0, 14420, 0, 14440, 0, 14460, 0, 14480, 0, 14500, 0, 14520, 0, 14540, 0, 14560, 0, 14580, 0, 14600, 0, 14620, 0, 14640, 0, 14660, 0, 14680, 0, 14700, 0, 14720, 0, 14740, 0, 14760, 0, 14780, 0, 14800, 0, 14820, 0, 14840, 0, 14860, 0, 14880, 0, 14900, 0, 14920, 0, 14940, 0, 14960, 0, 14980, 0, 15000, 0, 15020, 0, 15040, 0, 15060, 0, 15080, 0, 15100, 0, 15120, 0, 15140, 0, 15160, 0, 15180, 0, 15200, 0, 15220, 0, 15240, 0, 15260, 0, 15280, 0, 15300, 0, 15320, 0, 15340, 0, 15360, 0, 15380, 0, 15400, 0, 15420, 0, 15440, 0, 15460, 0, 15480, 0, 15500, 0, 15520, 0, 15540, 0, 15560, 0, 15580, 0, 15600, 0, 15620, 0, 15640, 0, 15660, 0, 15680, 0, 15700, 0, 15720, 0, 15740, 0, 15760, 0, 15780, 0, 15800, 0, 15820, 0, 15840, 0, 15860, 0, 15880, 0, 15900, 0, 15920, 0, 15940, 0, 15960, 0, 15980, 0, 16000, 0, 16020, 0, 16040, 0, 16060, 0, 16080, 0, 16100, 0, 16120, 0, 16140, 0, 16160, 0, 16180, 0, 16200, 0, 16220, 0, 16240, 0, 16260, 0, 16280, 0, 16300, 0, 16320, 0, 16340, 0, 16360, 0, 16380, 0, 16400, 0, 16420, 0, 16440, 0, 16460, 0, 16480, 0, 16500, 0, 16520, 0, 16540, 0, 16560, 0, 16580, 0, 16600, 0, 16620, 0, 16640, 0, 16660, 0, 16680, 0, 16700, 0, 16720, 0, 16740, 0, 16760, 0, 16780, 0, 16800, 0, 16820, 0, 16840, 0, 16860, 0, 16880, 0, 16900, 0, 16920, 0, 16940, 0, 16960, 0, 16980, 0, 17000, 0, 17020, 0, 17040, 0, 17060, 0, 17080, 0, 17100, 0, 17120, 0, 17140, 0, 17160, 0, 17180, 0, 17200, 0, 17220, 0, 17240, 0, 17260, 0, 17280, 0, 17300, 0, 17320, 0, 17340, 0, 17360, 0, 17380, 0, 17400, 0, 17420, 0, 17440, 0, 17460, 0, 17480, 0, 17500, 0, 17520, 0, 17540, 0, 17560, 0, 17580, 0, 17600, 0, 17620, 0, 17640, 0, 17660, 0, 17680, 0, 17700, 0, 17720, 0, 17740, 0, 17760, 0, 17780, 0, 17800, 0, 17820, 0, 17840, 0, 17860, 0, 17880, 0, 17900, 0, 17920, 0, 17940, 0, 17960, 0, 17980, 0, 18000, 0, 18020, 0, 18040, 0, 18060, 0, 18080, 0, 18100, 0, 18120, 0, 18140, 0, 18160, 0, 18180, 0, 18200, 0, 18220, 0, 18240, 0, 18260, 0, 18280, 0, 18300, 0, 18320, 0, 18340, 0, 18360, 0, 18380, 0, 18400, 0, 18420, 0, 18440, 0, 18460, 0, 18480, 0, 18500, 0, 18520, 0, 18540, 0, 18560, 0, 18580, 0, 18600, 0, 18620, 0, 18640, 0, 18660, 0, 18680, 0, 18700, 0, 18720, 0, 18740, 0, 18760, 0, 18780, 0, 18800, 0, 18820, 0, 18840, 0, 18860, 0, 18880, 0, 18900, 0, 18920, 0, 18940, 0, 18960, 0, 18980, 0, 19000, 0, 19020, 0, 19040, 0, 19060, 0, 19080, 0, 19100, 0, 19120, 0, 19140, 0, 19160, 0, 19180, 0, 19200, 0, 19220, 0, 19240, 0, 19260, 0, 19280, 0, 19300, 0, 19320, 0, 19340, 0, 19360, 0, 19380, 0, 19400, 0, 19420, 0, 19440, 0, 19460, 0, 19480, 0, 19500, 0, 19520, 0, 19540, 0, 19560, 0, 19580, 0, 19600, 0, 19620, 0, 19640, 0, 19660, 0, 19680, 0, 19700, 0, 19720, 0, 19740, 0, 19760, 0, 19780, 0, 19800, 0, 19820, 0, 19840, 0, 19860, 0, 19880, 0, 19900, 0, 19920, 0, 19940, 0, 19960, 0, 19980, 0, 20000, 0, 20020, 0, 20040, 0, 20060, 0, 20080, 0, 20100, 0, 20120, 0, 20140, 0, 20160, 0, 20180, 0, 20200, 0, 20220, 0, 20240, 0, 20260, 0, 20280, 0, 20300, 0, 20320, 0, 20340, 0, 20360, 0, 20380, 0, 20400, 0, 20420, 0, 20440, 0, 20460, 0, 20480, 0, 20500, 0, 20520, 0, 20540, 0, 20560, 0, 20580, 0, 20600, 0, 20620, 0, 20640, 0, 20660, 0, 20680, 0, 20700, 0, 20720, 0, 20740, 0, 20760, 0, 20780, 0, 20800, 0, 20820, 0, 20840, 0, 20860, 0, 20880, 0, 20900, 0, 20920, 0, 20940, 0, 20960, 0, 20980, 0, 21000, 0, 21020, 0, 21040, 0, 21060, 0, 21080, 0, 21100, 0, 21120, 0, 21140, 0, 21160, 0, 21180, 0, 21200, 0, 21220, 0, 21240, 0, 21260, 0, 21280, 0, 21300, 0, 21320, 0, 21340, 0, 21360, 0, 21380, 0, 21400, 0, 21420, 0, 21440, 0, 21460, 0, 21480, 0, 21500, 0, 21520, 0, 21540, 0, 21560, 0, 21580, 0, 21600, 0, 21620, 0, 21640, 0, 21660, 0, 21680, 0, 21700, 0, 21720, 0, 21740, 0, 21760, 0, 21780, 0, 21800, 0, 21820, 0, 21840, 0, 21860, 0, 21880, 0, 21900, 0, 21920, 0, 21940, 0, 21960, 0, 21980, 0, 22000, 0, 22020, 0, 22040, 0, 22060, 0, 22080, 0, 22100, 0, 22120, 0, 22140, 0, 22160, 0, 22180, 0, 22200, 0, 22220, 0, 22240, 0, 22260, 0, 22280, 0, 22300, 0, 22320, 0, 22340, 0, 22360, 0, 22380, 0, 22400, 0, 22420, 0, 22440, 0, 22460, 0, 22480, 0, 22500, 0, 22520, 0, 22540, 0, 22560, 0, 22580, 0, 22600, 0, 22620, 0, 22640, 0, 22660, 0, 22680, 0, 22700, 0, 22720, 0, 22740, 0, 22760, 0, 22780, 0, 22800, 0, 22820, 0, 22840, 0, 22860, 0, 22880, 0, 22900, 0, 22920, 0, 22940, 0, 22960, 0, 22980, 0, 23000, 0, 23020, 0, 23040, 0, 23060, 0, 23080, 0, 23100, 0, 23120, 0, 23140, 0, 23160, 0, 23180, 0, 23200, 0, 23220, 0, 23240, 0, 23260, 0, 23280, 0, 23300, 0, 23320, 0, 23340, 0, 23360, 0, 23380, 0, 23400, 0, 23420, 0, 23440, 0, 23460, 0, 23480, 0, 23500, 0, 23520, 0, 23540, 0, 23560, 0, 23580, 0, 23600, 0, 23620, 0, 23640, 0, 23660, 0, 23680, 0, 23700, 0, 23720, 0, 23740, 0, 23760, 0, 23780, 0, 23800, 0, 23820, 0, 23840, 0, 23860, 0, 23880, 0, 23900, 0, 23920, 0, 23940, 0, 23960, 0, 23980, 0, 24000, 0, 24020, 0, 24040, 0, 24060, 0, 24080, 0, 24100, 0, 24120, 0, 24140, 0, 24160, 0, 24180, 0, 24200, 0, 24220, 0, 24240, 0, 24260, 0, 24280, 0, 24300, 0, 24320, 0, 24340, 0, 24360, 0, 24380, 0, 24400, 0, 24420, 0, 24440, 0, 24460, 0, 24480, 0, 24500, 0, 24520, 0, 24540, 0, 24560, 0, 24580, 0, 24600, 0, 24620, 0, 24640, 0, 24660, 0, 24680, 0, 24700, 0, 24720, 0, 24740, 0, 24760, 0, 24780, 0, 24800, 0, 24820, 0, 24840, 0, 24860, 0, 24880, 0, 24900, 0, 24920, 0, 24940, 0, 24960, 0, 24980, 0, 25000, 0, 25020, 0, 25040, 0, 25060, 0, 25080, 0, 25100, 0, 25120, 0, 25140, 0, 25160, 0, 25180, 0, 25200, 0, 25220, 0, 25240, 0, 25260, 0, 25280, 0, 25300, 0, 25320, 0, 25340, 0, 25360, 0, 25380, 0, 25400, 0, 25420, 0, 25440, 0, 25460, 0, 25480, 0, 25500, 0, 25520, 0, 25540, 0, 25560, 0, 25580, 0, 25600, 0, 25620, 0, 25640, 0, 25660, 0, 25680, 0, 25700, 0, 25720, 0, 25740, 0, 25760, 0, 25780, 0, 25800, 0, 25820, 0, 25840, 0, 25860, 0, 25880, 0, 25900, 0, 25920, 0, 25940, 0, 25960, 0, 25980, 0, 26000, 0, 26020, 0, 26040, 0, 26060, 0, 26080, 0, 26100, 0, 26120, 0, 26140, 0, 26160, 0, 26180, 0, 26200, 0, 26220, 0, 26240, 0, 26260, 0, 26280, 0, 26300, 0, 26320, 0, 26340, 0, 26360, 0, 26380, 0, 26400, 0, 26420, 0, 26440, 0, 26460, 0, 26480, 0, 26500, 0, 26520, 0, 26540, 0, 26560, 0, 26580, 0, 26600, 0, 26620, 0, 26640, 0, 26660, 0, 26680, 0, 26700, 0, 26720, 0, 26740, 0, 26760, 0, 26780, 0, 26800, 0, 26820, 0, 26840, 0, 26860, 0, 26880, 0, 26900, 0, 26920, 0, 26940, 0, 26960, 0, 26980, 0, 27000, 0, 27020, 0, 27040, 0, 27060, 0, 27080, 0, 27100, 0, 27120, 0, 27140, 0, 27160, 0, 27180, 0, 27200, 0, 27220, 0, 27240, 0, 27260, 0, 27280, 0, 27300, 0, 27320, 0, 27340, 0, 27360, 0, 27380, 0, 27400, 0, 27420, 0, 27440, 0, 27460, 0, 27480, 0, 27500, 0, 27520, 0, 27540, 0, 27560, 0, 27580, 0, 27600, 0, 27620, 0, 27640, 0, 27660, 0, 27680, 0, 27700, 0, 27720, 0, 27740, 0, 27760, 0, 27780, 0, 27800, 0, 27820, 0, 27840, 0, 27860, 0, 27880, 0, 27900, 0, 27920, 0, 27940, 0, 27960, 0, 27980, 0, 28000, 0, 28020, 0, 28040, 0, 28060, 0, 28080, 0, 28100, 0, 28120, 0, 28140, 0, 28160, 0, 28180, 0, 28200, 0, 28220, 0, 28240, 0, 28260, 0, 28280, 0, 28300, 0, 28320, 0, 28340, 0, 28360, 0, 28380, 0, 28400, 0, 28420, 0, 28440, 0, 28460, 0, 28480, 0, 28500, 0, 28520, 0, 28540, 0, 28560, 0, 28580, 0, 28600, 0, 28620, 0, 28640, 0, 28660, 0, 28680, 0, 28700, 0, 28720, 0, 28740, 0, 28760, 0, 28780, 0, 28800, 0, 28820, 0, 28840, 0, 28860, 0, 28880, 0, 28900, 0, 28920, 0, 28940, 0, 28960, 0, 28980, 0, 29000, 0, 29020, 0, 29040, 0, 29060, 0, 29080, 0, 29100, 0, 29120, 0, 29140, 0, 29160, 0, 29180, 0, 29200, 0, 29220, 0, 29240, 0, 29260, 0, 29280, 0, 29300, 0, 29320, 0, 29340, 0, 29360, 0, 29380, 0, 29400, 0, 29420, 0, 29440, 0, 29460, 0, 29480, 0, 29500, 0, 29520, 0, 29540, 0, 29560, 0, 29580, 0, 29600, 0, 29620, 0, 29640, 0, 29660, 0, 29680, 0, 29700, 0, 29720, 0, 29740, 0, 29760, 0, 29780, 0, 29800, 0, 29820, 0, 29840, 0, 29860, 0, 29880, 0, 29900, 0, 29920, 0, 29940, 0, 29960, 0, 29980, 0, 30000, 0, 30020, 0, 30040, 0, 30060, 0, 30080, 0, 30100, 0, 30120, 0, 30140, 0, 30160, 0, 30180, 0, 30200, 0, 30220, 0, 30240, 0, 30260, 0, 30280, 0, 30300, 0, 30320, 0, 30340, 0, 30360, 0, 30380, 0, 30400, 0, 30420, 0, 30440, 0, 30460, 0, 30480, 0, 30500, 0, 30520, 0, 30540, 0, 30560, 0, 30580, 0, 30600, 0, 30620, 0, 30640, 0, 30660, 0, 30680, 0, 30700, 0, 30720, 0, 30740, 0, 30760, 0, 30780, 0, 30800, 0, 30820, 0, 30840, 0, 30860, 0, 30880, 0, 30900, 0, 30920, 0, 30940, 0, 30960, 0, 30980, 0, 31000, 0, 31020, 0, 31040, 0, 31060, 0, 31080, 0, 31100, 0, 31120, 0, 31140, 0, 31160, 0, 31180, 0, 31200, 0, 31220, 0, 31240, 0, 31260, 0, 31280, 0, 31300, 0, 31320, 0, 31340, 0, 31360, 0, 31380, 0, 31400, 0, 31420, 0, 31440, 0, 31460, 0, 31480, 0, 31500, 0, 31520, 0, 31540, 0, 31560, 0, 31580, 0, 31600, 0, 31620, 0, 31640, 0, 31660, 0, 31680, 0, 31700, 0, 31720, 0, 31740, 0, 31760, 0, 31780, 0, 31800, 0, 31820, 0, 31840, 0, 31860, 0, 31880, 0, 31900, 0, 31920, 0, 31940, 0, 31960, 0, 31980, 0, 32000, 0, 32020, 0, 32040, 0, 32060, 0, 32080, 0, 32100, 0, 32120, 0, 32140, 0, 32160, 0, 32180, 0, 32200, 0, 32220, 0, 32240, 0, 32260, 0, 32280, 0, 32300, 0, 32320, 0, 32340, 0, 32360, 0, 32380, 0, 32400, 0, 32420, 0, 32440, 0, 32460, 0, 32480, 0, 32500, 0, 32520, 0, 32540, 0, 32560, 0, 32580, 0, 32600, 0, 32620, 0, 32640, 0, 32660, 0, 32680, 0, 32700, 0, 32720, 0, 32740, 0, 32760, 0, 32780, 0, 32800, 0, 32820, 0, 32840, 0, 32860, 0, 32880, 0, 32900, 0, 32920, 0, 32940, 0, 32960, 0, 32980, 0, 33000, 0, 33020, 0, 33040, 0, 33060, 0, 33080, 0, 33100, 0, 33120, 0, 33140, 0, 33160, 0, 33180, 0, 33200, 0, 33220, 0, 33240, 0, 33260, 0, 33280, 0, 33300, 0, 33320, 0, 33340, 0, 33360, 0, 33380, 0, 33400, 0, 33420, 0, 33440, 0, 33460, 0, 33480, 0, 33500, 0, 33520, 0, 33540, 0, 33560, 0, 33580, 0, 33600, 0, 33620, 0, 33640, 0, 33660, 0, 33680, 0, 33700, 0, 33720, 0, 33740, 0, 33760, 0, 33780, 0, 33800, 0, 33820, 0, 33840, 0, 33860, 0, 33880, 0, 33900, 0, 33920, 0, 33940, 0, 33960, 0, 33980, 0, 34000, 0, 34020, 0, 34040, 0, 34060, 0, 34080, 0, 34100, 0, 34120, 0, 34140, 0, 34160, 0, 34180, 0, 34200, 0, 34220, 0, 34240, 0, 34260, 0, 34280, 0, 34300, 0, 34320, 0, 34340, 0, 34360, 0, 34380, 0, 34400, 0, 34420, 0, 34440, 0, 34460, 0, 34480, 0, 34500, 0, 34520, 0, 34540, 0, 34560, 0, 34580, 0, 34600, 0, 34620, 0, 34640, 0, 34660, 0, 34680, 0, 34700, 0, 34720, 0, 34740, 0, 34760, 0, 34780, 0, 34800, 0, 34820, 0, 34840, 0, 34860, 0, 34880, 0, 34900, 0, 34920, 0, 34940, 0, 34960, 0, 34980, 0, 35000, 0, 35020, 0, 35040, 0, 35060, 0, 35080, 0, 35100, 0, 35120, 0, 35140, 0, 35160, 0, 35180, 0, 35200, 0, 35220, 0, 35240, 0, 35260, 0, 35280, 0, 35300, 0, 35320, 0, 35340, 0, 35360, 0, 35380, 0, 35400, 0, 35420, 0, 35440, 0, 35460, 0, 35480, 0, 35500, 0, 35520, 0, 35540, 0, 35560, 0, 35580, 0, 35600, 0, 35620, 0, 35640, 0, 35660, 0, 35680, 0, 35700, 0, 35720, 0, 35740, 0, 35760, 0, 35780, 0, 35800, 0, 35820, 0, 35840, 0, 35860, 0, 35880, 0, 35900, 0, 35920, 0, 35940, 0, 35960, 0, 35980, 0, 36000, 0, 36020, 0, 36040, 0, 36060, 0, 36080, 0, 36100, 0, 36120, 0, 36140, 0, 36160, 0, 36180, 0, 36200, 0, 36220, 0, 36240, 0, 36260, 0, 36280, 0, 36300, 0, 36320, 0, 36340, 0, 36360, 0, 36380, 0, 36400, 0, 36420, 0, 36440, 0, 36460, 0, 36480, 0, 36500, 0, 36520, 0, 36540, 0, 36560, 0, 36580, 0, 36600, 0, 36620, 0, 36640, 0, 36660, 0, 36680, 0, 36700, 0, 36720, 0, 36740, 0, 36760, 0, 36780, 0, 36800, 0, 36820, 0, 36840, 0, 36860, 0, 36880, 0, 36900, 0, 36920, 0, 36940, 0, 36960, 0, 36980, 0, 37000, 0, 37020, 0, 37040, 0, 37060, 0, 37080, 0, 37100, 0, 37120, 0, 37140, 0, 37160, 0, 37180, 0, 37200, 0, 37220, 0, 37240, 0, 37260, 0, 37280, 0, 37300, 0, 37320, 0, 37340, 0, 37360, 0, 37380, 0, 37400, 0, 37420, 0, 37440, 0, 37460, 0, 37480, 0, 37500, 0, 37520, 0, 37540, 0, 37560, 0, 37580, 0, 37600, 0, 37620, 0, 37640, 0, 37660, 0, 37680, 0, 37700, 0, 37720, 0, 37740, 0, 37760, 0, 37780, 0, 37800, 0, 37820, 0, 37840, 0, 37860, 0, 37880, 0, 37900, 0, 37920, 0, 37940, 0, 37960, 0, 37980, 0, 38000, 0, 38020, 0, 38040, 0, 38060, 0, 38080, 0, 38100, 0, 38120, 0, 38140, 0, 38160, 0, 38180, 0, 38200, 0, 38220, 0, 38240, 0, 38260, 0, 38280, 0, 38300, 0, 38320, 0, 38340, 0, 38360, 0, 38380, 0, 38400, 0, 38420, 0, 38440, 0, 38460, 0, 38480, 0, 38500, 0, 38520, 0, 38540, 0, 38560, 0, 38580, 0, 38600, 0, 38620, 0, 38640, 0, 38660, 0, 38680, 0, 38700, 0, 38720, 0, 38740, 0, 38760, 0, 38780, 0, 38800, 0, 38820, 0, 38840, 0, 38860, 0, 38880, 0, 38900, 0, 38920, 0, 38940, 0, 38960, 0, 38980, 0, 39000, 0, 39020, 0, 39040, 0, 39060, 0, 39080, 0, 39100, 0, 39120, 0, 39140, 0, 39160, 0, 39180, 0, 39200, 0, 39220, 0, 39240, 0, 39260, 0, 39280, 0, 39300, 0, 39320, 0, 39340, 0, 39360, 0, 39380, 0, 39400, 0, 39420, 0, 39440, 0, 39460, 0, 39480, 0, 39500, 0, 39520, 0, 39540, 0, 39560, 0, 39580, 0, 39600, 0, 39620, 0, 39640, 0, 39660, 0, 39680, 0, 39700, 0, 39720, 0, 39740, 0, 39760, 0, 39780, 0, 39800, 0, 39820, 0, 39840, 0, 39860, 0, 39880, 0, 39900, 0, 39920, 0, 39940, 0, 39960, 0, 39980, 0, 39999, 0, 39999, 210, 0, 210)
uv = PackedVector2Array(0, 0, 80, 0, 160, 0, 240, 0, 320, 0, 400, 0, 480, 0, 560, 0, 640, 0, 720, 0, 800, 0, 880, 0, 960, 0, 1040, 0, 1120, 0, 1200, 0, 1280, 0, 1360, 0, 1440, 0, 1520, 0, 1600, 0, 1680, 0, 1760, 0, 1840, 0, 1920, 0, 2000, 0, 2080, 0, 2160, 0, 2240, 0, 2320, 0, 2400, 0, 2480, 0, 2560, 0, 2640, 0, 2720, 0, 2800, 0, 2880, 0, 2960, 0, 3040, 0, 3120, 0, 3200, 0, 3280, 0, 3360, 0, 3440, 0, 3520, 0, 3600, 0, 3680, 0, 3760, 0, 3840, 0, 3920, 0, 4000, 0, 4080, 0, 4160, 0, 4240, 0, 4320, 0, 4400, 0, 4480, 0, 4560, 0, 4640, 0, 4720, 0, 4800, 0, 4880, 0, 4960, 0, 5040, 0, 5120, 0, 5200, 0, 5280, 0, 5360, 0, 5440, 0, 5520, 0, 5600, 0, 5680, 0, 5760, 0, 5840, 0, 5920, 0, 6000, 0, 6080, 0, 6160, 0, 6240, 0, 6320, 0, 6400, 0, 6480, 0, 6560, 0, 6640, 0, 6720, 0, 6800, 0, 6880, 0, 6960, 0, 7040, 0, 7120, 0, 7200, 0, 7280, 0, 7360, 0, 7440, 0, 7520, 0, 7600, 0, 7680, 0, 7760, 0, 7840, 0, 7920, 0, 8000, 0, 8080, 0, 8160, 0, 8240, 0, 8320, 0, 8400, 0, 8480, 0, 8560, 0, 8640, 0, 8720, 0, 8800, 0, 8880, 0, 8960, 0, 9040, 0, 9120, 0, 9200, 0, 9280, 0, 9360, 0, 9440, 0, 9520, 0, 9600, 0, 9680, 0, 9760, 0, 9840, 0, 9920, 0, 10000, 0, 10080, 0, 10160, 0, 10240, 0, 10320, 0, 10400, 0, 10480, 0, 10560, 0, 10640, 0, 10720, 0, 10800, 0, 10880, 0, 10960, 0, 11040, 0, 11120, 0, 11200, 0, 11280, 0, 11360, 0, 11440, 0, 11520, 0, 11600, 0, 11680, 0, 11760, 0, 11840, 0, 11920, 0, 12000, 0, 12080, 0, 12160, 0, 12240, 0, 12320, 0, 12400, 0, 12480, 0, 12560, 0, 12640, 0, 12720, 0, 12800, 0, 12880, 0, 12960, 0, 13040, 0, 13120, 0, 13200, 0, 13280, 0, 13360, 0, 13440, 0, 13520, 0, 13600, 0, 13680, 0, 13760, 0, 13840, 0, 13920, 0, 14000, 0, 14080, 0, 14160, 0, 14240, 0, 14320, 0, 14400, 0, 14480, 0, 14560, 0, 14640, 0, 14720, 0, 14800, 0, 14880, 0, 14960, 0, 15040, 0, 15120, 0, 15200, 0, 15280, 0, 15360, 0, 15440, 0, 15520, 0, 15600, 0, 15680, 0, 15760, 0, 15840, 0, 15920, 0, 16000, 0, 16080, 0, 16160, 0, 16240, 0, 16320, 0, 16400, 0, 16480, 0, 16560, 0, 16640, 0, 16720, 0, 16800, 0, 16880, 0, 16960, 0, 17040, 0, 17120, 0, 17200, 0, 17280, 0, 17360, 0, 17440, 0, 17520, 0, 17600, 0, 17680, 0, 17760, 0, 17840, 0, 17920, 0, 18000, 0, 18080, 0, 18160, 0, 18240, 0, 18320, 0, 18400, 0, 18480, 0, 18560, 0, 18640, 0, 18720, 0, 18800, 0, 18880, 0, 18960, 0, 19040, 0, 19120, 0, 19200, 0, 19280, 0, 19360, 0, 19440, 0, 19520, 0, 19600, 0, 19680, 0, 19760, 0, 19840, 0, 19920, 0, 20000, 0, 20080, 0, 20160, 0, 20240, 0, 20320, 0, 20400, 0, 20480, 0, 20560, 0, 20640, 0, 20720, 0, 20800, 0, 20880, 0, 20960, 0, 21040, 0, 21120, 0, 21200, 0, 21280, 0, 21360, 0, 21440, 0, 21520, 0, 21600, 0, 21680, 0, 21760, 0, 21840, 0, 21920, 0, 22000, 0, 22080, 0, 22160, 0, 22240, 0, 22320, 0, 22400, 0, 22480, 0, 22560, 0, 22640, 0, 22720, 0, 22800, 0, 22880, 0, 22960, 0, 23040, 0, 23120, 0, 23200, 0, 23280, 0, 23360, 0, 23440, 0, 23520, 0, 23600, 0, 23680, 0, 23760, 0, 23840, 0, 23920, 0, 24000, 0, 24080, 0, 24160, 0, 24240, 0, 24320, 0, 24400, 0, 24480, 0, 24560, 0, 24640, 0, 24720, 0, 24800, 0, 24880, 0, 24960, 0, 25040, 0, 25120, 0, 25200, 0, 25280, 0, 25360, 0, 25440, 0, 25520, 0, 25600, 0, 25680, 0, 25760, 0, 25840, 0, 25920, 0, 26000, 0, 26080, 0, 26160, 0, 26240, 0, 26320, 0, 26400, 0, 26480, 0, 26560, 0, 26640, 0, 26720, 0, 26800, 0, 26880, 0, 26960, 0, 27040, 0, 27120, 0, 27200, 0, 27280, 0, 27360, 0, 27440, 0, 27520, 0, 27600, 0, 27680, 0, 27760, 0, 27840, 0, 27920, 0, 28000, 0, 28080, 0, 28160, 0, 28240, 0, 28320, 0, 28400, 0, 28480, 0, 28560, 0, 28640, 0, 28720, 0, 28800, 0, 28880, 0, 28960, 0, 29040, 0, 29120, 0, 29200, 0, 29280, 0, 29360, 0, 29440, 0, 29520, 0, 29600, 0, 29680, 0, 29760, 0, 29840, 0, 29920, 0, 30000, 0, 30080, 0, 30160, 0, 30240, 0, 30320, 0, 30400, 0, 30480, 0, 30560, 0, 30640, 0, 30720, 0, 30800, 0, 30880, 0, 30960, 0, 31040, 0, 31120, 0, 31200, 0, 31280, 0, 31360, 0, 31440, 0, 31520, 0, 31600, 0, 31680, 0, 31760, 0, 31840, 0, 31920, 0, 32000, 0, 32080, 0, 32160, 0, 32240, 0, 32320, 0, 32400, 0, 32480, 0, 32560, 0, 32640, 0, 32720, 0, 32800, 0, 32880, 0, 32960, 0, 33040, 0, 33120, 0, 33200, 0, 33280, 0, 33360, 0, 33440, 0, 33520, 0, 33600, 0, 33680, 0, 33760, 0, 33840, 0, 33920, 0, 34000, 0, 34080, 0, 34160, 0, 34240, 0, 34320, 0, 34400, 0, 34480, 0, 34560, 0, 34640, 0, 34720, 0, 34800, 0, 34880, 0, 34960, 0, 35040, 0, 35120, 0, 35200, 0, 35280, 0, 35360, 0, 35440, 0, 35520, 0, 35600, 0, 35680, 0, 35760, 0, 35840, 0, 35920, 0, 36000, 0, 36080, 0, 36160, 0, 36240, 0, 36320, 0, 36400, 0, 36480, 0, 36560, 0, 36640, 0, 36720, 0, 36800, 0, 36880, 0, 36960, 0, 37040, 0, 37120, 0, 37200, 0, 37280, 0, 37360, 0, 37440, 0, 37520, 0, 37600, 0, 37680, 0, 37760, 0, 37840, 0, 37920, 0, 38000, 0, 38080, 0, 38160, 0, 38240, 0, 38320, 0, 38400, 0, 38480, 0, 38560, 0, 38640, 0, 38720, 0, 38800, 0, 38880, 0, 38960, 0, 39040, 0, 39120, 0, 39200, 0, 39280, 0, 39360, 0, 39440, 0, 39520, 0, 39600, 0, 39680, 0, 39760, 0, 39840, 0, 39920, 0, 40000, 0, 40080, 0, 40160, 0, 40240, 0, 40320, 0, 40400, 0, 40480, 0, 40560, 0, 40640, 0, 40720, 0, 40800, 0, 40880, 0, 40960, 0, 41040, 0, 41120, 0, 41200, 0, 41280, 0, 41360, 0, 41440, 0, 41520, 0, 41600, 0, 41680, 0, 41760, 0, 41840, 0, 41920, 0, 42000, 0, 42080, 0, 42160, 0, 42240, 0, 42320, 0, 42400, 0, 42480, 0, 42560, 0, 42640, 0, 42720, 0, 42800, 0, 42880, 0, 42960, 0, 43040, 0, 43120, 0, 43200, 0, 43280, 0, 43360, 0, 43440, 0, 43520, 0, 43600, 0, 43680, 0, 43760, 0, 43840, 0, 43920, 0, 44000, 0, 44080, 0, 44160, 0, 44240, 0, 44320, 0, 44400, 0, 44480, 0, 44560, 0, 44640, 0, 44720, 0, 44800, 0, 44880, 0, 44960, 0, 45040, 0, 45120, 0, 45200, 0, 45280, 0, 45360, 0, 45440, 0, 45520, 0, 45600, 0, 45680, 0, 45760, 0, 45840, 0, 45920, 0, 46000, 0, 46080, 0, 46160, 0, 46240, 0, 46320, 0, 46400, 0, 46480, 0, 46560, 0, 46640, 0, 46720, 0, 46800, 0, 46880, 0, 46960, 0, 47040, 0, 47120, 0, 47200, 0, 47280, 0, 47360, 0, 47440, 0, 47520, 0, 47600, 0, 47680, 0, 47760, 0, 47840, 0, 47920, 0, 48000, 0, 48080, 0, 48160, 0, 48240, 0, 48320, 0, 48400, 0, 48480, 0, 48560, 0, 48640, 0, 48720, 0, 48800, 0, 48880, 0, 48960, 0, 49040, 0, 49120, 0, 49200, 0, 49280, 0, 49360, 0, 49440, 0, 49520, 0, 49600, 0, 49680, 0, 49760, 0, 49840, 0, 49920, 0, 50000, 0, 50080, 0, 50160, 0, 50240, 0, 50320, 0, 50400, 0, 50480, 0, 50560, 0, 50640, 0, 50720, 0, 50800, 0, 50880, 0, 50960, 0, 51040, 0, 51120, 0, 51200, 0, 51280, 0, 51360, 0, 51440, 0, 51520, 0, 51600, 0, 51680, 0, 51760, 0, 51840, 0, 51920, 0, 52000, 0, 52080, 0, 52160, 0, 52240, 0, 52320, 0, 52400, 0, 52480, 0, 52560, 0, 52640, 0, 52720, 0, 52800, 0, 52880, 0, 52960, 0, 53040, 0, 53120, 0, 53200, 0, 53280, 0, 53360, 0, 53440, 0, 53520, 0, 53600, 0, 53680, 0, 53760, 0, 53840, 0, 53920, 0, 54000, 0, 54080, 0, 54160, 0, 54240, 0, 54320, 0, 54400, 0, 54480, 0, 54560, 0, 54640, 0, 54720, 0, 54800, 0, 54880, 0, 54960, 0, 55040, 0, 55120, 0, 55200, 0, 55280, 0, 55360, 0, 55440, 0, 55520, 0, 55600, 0, 55680, 0, 55760, 0, 55840, 0, 55920, 0, 56000, 0, 56080, 0, 56160, 0, 56240, 0, 56320, 0, 56400, 0, 56480, 0, 56560, 0, 56640, 0, 56720, 0, 56800, 0, 56880, 0, 56960, 0, 57040, 0, 57120, 0, 57200, 0, 57280, 0, 57360, 0, 57440, 0, 57520, 0, 57600, 0, 57680, 0, 57760, 0, 57840, 0, 57920, 0, 58000, 0, 58080, 0, 58160, 0, 58240, 0, 58320, 0, 58400, 0, 58480, 0, 58560, 0, 58640, 0, 58720, 0, 58800, 0, 58880, 0, 58960, 0, 59040, 0, 59120, 0, 59200, 0, 59280, 0, 59360, 0, 59440, 0, 59520, 0, 59600, 0, 59680, 0, 59760, 0, 59840, 0, 59920, 0, 60000, 0, 60080, 0, 60160, 0, 60240, 0, 60320, 0, 60400, 0, 60480, 0, 60560, 0, 60640, 0, 60720, 0, 60800, 0, 60880, 0, 60960, 0, 61040, 0, 61120, 0, 61200, 0, 61280, 0, 61360, 0, 61440, 0, 61520, 0, 61600, 0, 61680, 0, 61760, 0, 61840, 0, 61920, 0, 62000, 0, 62080, 0, 62160, 0, 62240, 0, 62320, 0, 62400, 0, 62480, 0, 62560, 0, 62640, 0, 62720, 0, 62800, 0, 62880, 0, 62960, 0, 63040, 0, 63120, 0, 63200, 0, 63280, 0, 63360, 0, 63440, 0, 63520, 0, 63600, 0, 63680, 0, 63760, 0, 63840, 0, 63920, 0, 64000, 0, 64080, 0, 64160, 0, 64240, 0, 64320, 0, 64400, 0, 64480, 0, 64560, 0, 64640, 0, 64720, 0, 64800, 0, 64880, 0, 64960, 0, 65040, 0, 65120, 0, 65200, 0, 65280, 0, 65360, 0, 65440, 0, 65520, 0, 65600, 0, 65680, 0, 65760, 0, 65840, 0, 65920, 0, 66000, 0, 66080, 0, 66160, 0, 66240, 0, 66320, 0, 66400, 0, 66480, 0, 66560, 0, 66640, 0, 66720, 0, 66800, 0, 66880, 0, 66960, 0, 67040, 0, 67120, 0, 67200, 0, 67280, 0, 67360, 0, 67440, 0, 67520, 0, 67600, 0, 67680, 0, 67760, 0, 67840, 0, 67920, 0, 68000, 0, 68080, 0, 68160, 0, 68240, 0, 68320, 0, 68400, 0, 68480, 0, 68560, 0, 68640, 0, 68720, 0, 68800, 0, 68880, 0, 68960, 0, 69040, 0, 69120, 0, 69200, 0, 69280, 0, 69360, 0, 69440, 0, 69520, 0, 69600, 0, 69680, 0, 69760, 0, 69840, 0, 69920, 0, 70000, 0, 70080, 0, 70160, 0, 70240, 0, 70320, 0, 70400, 0, 70480, 0, 70560, 0, 70640, 0, 70720, 0, 70800, 0, 70880, 0, 70960, 0, 71040, 0, 71120, 0, 71200, 0, 71280, 0, 71360, 0, 71440, 0, 71520, 0, 71600, 0, 71680, 0, 71760, 0, 71840, 0, 71920, 0, 72000, 0, 72080, 0, 72160, 0, 72240, 0, 72320, 0, 72400, 0, 72480, 0, 72560, 0, 72640, 0, 72720, 0, 72800, 0, 72880, 0, 72960, 0, 73040, 0, 73120, 0, 73200, 0, 73280, 0, 73360, 0, 73440, 0, 73520, 0, 73600, 0, 73680, 0, 73760, 0, 73840, 0, 73920, 0, 74000, 0, 74080, 0, 74160, 0, 74240, 0, 74320, 0, 74400, 0, 74480, 0, 74560, 0, 74640, 0, 74720, 0, 74800, 0, 74880, 0, 74960, 0, 75040, 0, 75120, 0, 75200, 0, 75280, 0, 75360, 0, 75440, 0, 75520, 0, 75600, 0, 75680, 0, 75760, 0, 75840, 0, 75920, 0, 76000, 0, 76080, 0, 76160, 0, 76240, 0, 76320, 0, 76400, 0, 76480, 0, 76560, 0, 76640, 0, 76720, 0, 76800, 0, 76880, 0, 76960, 0, 77040, 0, 77120, 0, 77200, 0, 77280, 0, 77360, 0, 77440, 0, 77520, 0, 77600, 0, 77680, 0, 77760, 0, 77840, 0, 77920, 0, 78000, 0, 78080, 0, 78160, 0, 78240, 0, 78320, 0, 78400, 0, 78480, 0, 78560, 0, 78640, 0, 78720, 0, 78800, 0, 78880, 0, 78960, 0, 79040, 0, 79120, 0, 79200, 0, 79280, 0, 79360, 0, 79440, 0, 79520, 0, 79600, 0, 79680, 0, 79760, 0, 79840, 0, 79920, 0, 80000, 0, 80080, 0, 80160, 0, 80240, 0, 80320, 0, 80400, 0, 80480, 0, 80560, 0, 80640, 0, 80720, 0, 80800, 0, 80880, 0, 80960, 0, 81040, 0, 81120, 0, 81200, 0, 81280, 0, 81360, 0, 81440, 0, 81520, 0, 81600, 0, 81680, 0, 81760, 0, 81840, 0, 81920, 0, 82000, 0, 82080, 0, 82160, 0, 82240, 0, 82320, 0, 82400, 0, 82480, 0, 82560, 0, 82640, 0, 82720, 0, 82800, 0, 82880, 0, 82960, 0, 83040, 0, 83120, 0, 83200, 0, 83280, 0, 83360, 0, 83440, 0, 83520, 0, 83600, 0, 83680, 0, 83760, 0, 83840, 0, 83920, 0, 84000, 0, 84080, 0, 84160, 0, 84240, 0, 84320, 0, 84400, 0, 84480, 0, 84560, 0, 84640, 0, 84720, 0, 84800, 0, 84880, 0, 84960, 0, 85040, 0, 85120, 0, 85200, 0, 85280, 0, 85360, 0, 85440, 0, 85520, 0, 85600, 0, 85680, 0, 85760, 0, 85840, 0, 85920, 0, 86000, 0, 86080, 0, 86160, 0, 86240, 0, 86320, 0, 86400, 0, 86480, 0, 86560, 0, 86640, 0, 86720, 0, 86800, 0, 86880, 0, 86960, 0, 87040, 0, 87120, 0, 87200, 0, 87280, 0, 87360, 0, 87440, 0, 87520, 0, 87600, 0, 87680, 0, 87760, 0, 87840, 0, 87920, 0, 88000, 0, 88080, 0, 88160, 0, 88240, 0, 88320, 0, 88400, 0, 88480, 0, 88560, 0, 88640, 0, 88720, 0, 88800, 0, 88880, 0, 88960, 0, 89040, 0, 89120, 0, 89200, 0, 89280, 0, 89360, 0, 89440, 0, 89520, 0, 89600, 0, 89680, 0, 89760, 0, 89840, 0, 89920, 0, 90000, 0, 90080, 0, 90160, 0, 90240, 0, 90320, 0, 90400, 0, 90480, 0, 90560, 0, 90640, 0, 90720, 0, 90800, 0, 90880, 0, 90960, 0, 91040, 0, 91120, 0, 91200, 0, 91280, 0, 91360, 0, 91440, 0, 91520, 0, 91600, 0, 91680, 0, 91760, 0, 91840, 0, 91920, 0, 92000, 0, 92080, 0, 92160, 0, 92240, 0, 92320, 0, 92400, 0, 92480, 0, 92560, 0, 92640, 0, 92720, 0, 92800, 0, 92880, 0, 92960, 0, 93040, 0, 93120, 0, 93200, 0, 93280, 0, 93360, 0, 93440, 0, 93520, 0, 93600, 0, 93680, 0, 93760, 0, 93840, 0, 93920, 0, 94000, 0, 94080, 0, 94160, 0, 94240, 0, 94320, 0, 94400, 0, 94480, 0, 94560, 0, 94640, 0, 94720, 0, 94800, 0, 94880, 0, 94960, 0, 95040, 0, 95120, 0, 95200, 0, 95280, 0, 95360, 0, 95440, 0, 95520, 0, 95600, 0, 95680, 0, 95760, 0, 95840, 0, 95920, 0, 96000, 0, 96080, 0, 96160, 0, 96240, 0, 96320, 0, 96400, 0, 96480, 0, 96560, 0, 96640, 0, 96720, 0, 96800, 0, 96880, 0, 96960, 0, 97040, 0, 97120, 0, 97200, 0, 97280, 0, 97360, 0, 97440, 0, 97520, 0, 97600, 0, 97680, 0, 97760, 0, 97840, 0, 97920, 0, 98000, 0, 98080, 0, 98160, 0, 98240, 0, 98320, 0, 98400, 0, 98480, 0, 98560, 0, 98640, 0, 98720, 0, 98800, 0, 98880, 0, 98960, 0, 99040, 0, 99120, 0, 99200, 0, 99280, 0, 99360, 0, 99440, 0, 99520, 0, 99600, 0, 99680, 0, 99760, 0, 99840, 0, 99920, 0, 100000, 0, 100080, 0, 100160, 0, 100240, 0, 100320, 0, 100400, 0, 100480, 0, 100560, 0, 100640, 0, 100720, 0, 100800, 0, 100880, 0, 100960, 0, 101040, 0, 101120, 0, 101200, 0, 101280, 0, 101360, 0, 101440, 0, 101520, 0, 101600, 0, 101680, 0, 101760, 0, 101840, 0, 101920, 0, 102000, 0, 102080, 0, 102160, 0, 102240, 0, 102320, 0, 102400, 0, 102480, 0, 102560, 0, 102640, 0, 102720, 0, 102800, 0, 102880, 0, 102960, 0, 103040, 0, 103120, 0, 103200, 0, 103280, 0, 103360, 0, 103440, 0, 103520, 0, 103600, 0, 103680, 0, 103760, 0, 103840, 0, 103920, 0, 104000, 0, 104080, 0, 104160, 0, 104240, 0, 104320, 0, 104400, 0, 104480, 0, 104560, 0, 104640, 0, 104720, 0, 104800, 0, 104880, 0, 104960, 0, 105040, 0, 105120, 0, 105200, 0, 105280, 0, 105360, 0, 105440, 0, 105520, 0, 105600, 0, 105680, 0, 105760, 0, 105840, 0, 105920, 0, 106000, 0, 106080, 0, 106160, 0, 106240, 0, 106320, 0, 106400, 0, 106480, 0, 106560, 0, 106640, 0, 106720, 0, 106800, 0, 106880, 0, 106960, 0, 107040, 0, 107120, 0, 107200, 0, 107280, 0, 107360, 0, 107440, 0, 107520, 0, 107600, 0, 107680, 0, 107760, 0, 107840, 0, 107920, 0, 108000, 0, 108080, 0, 108160, 0, 108240, 0, 108320, 0, 108400, 0, 108480, 0, 108560, 0, 108640, 0, 108720, 0, 108800, 0, 108880, 0, 108960, 0, 109040, 0, 109120, 0, 109200, 0, 109280, 0, 109360, 0, 109440, 0, 109520, 0, 109600, 0, 109680, 0, 109760, 0, 109840, 0, 109920, 0, 110000, 0, 110080, 0, 110160, 0, 110240, 0, 110320, 0, 110400, 0, 110480, 0, 110560, 0, 110640, 0, 110720, 0, 110800, 0, 110880, 0, 110960, 0, 111040, 0, 111120, 0, 111200, 0, 111280, 0, 111360, 0, 111440, 0, 111520, 0, 111600, 0, 111680, 0, 111760, 0, 111840, 0, 111920, 0, 112000, 0, 112080, 0, 112160, 0, 112240, 0, 112320, 0, 112400, 0, 112480, 0, 112560, 0, 112640, 0, 112720, 0, 112800, 0, 112880, 0, 112960, 0, 113040, 0, 113120, 0, 113200, 0, 113280, 0, 113360, 0, 113440, 0, 113520, 0, 113600, 0, 113680, 0, 113760, 0, 113840, 0, 113920, 0, 114000, 0, 114080, 0, 114160, 0, 114240, 0, 114320, 0, 114400, 0, 114480, 0, 114560, 0, 114640, 0, 114720, 0, 114800, 0, 114880, 0, 114960, 0, 115040, 0, 115120, 0, 115200, 0, 115280, 0, 115360, 0, 115440, 0, 115520, 0, 115600, 0, 115680, 0, 115760, 0, 115840, 0, 115920, 0, 116000, 0, 116080, 0, 116160, 0, 116240, 0, 116320, 0, 116400, 0, 116480, 0, 116560, 0, 116640, 0, 116720, 0, 116800, 0, 116880, 0, 116960, 0, 117040, 0, 117120, 0, 117200, 0, 117280, 0, 117360, 0, 117440, 0, 117520, 0, 117600, 0, 117680, 0, 117760, 0, 117840, 0, 117920, 0, 118000, 0, 118080, 0, 118160, 0, 118240, 0, 118320, 0, 118400, 0, 118480, 0, 118560, 0, 118640, 0, 118720, 0, 118800, 0, 118880, 0, 118960, 0, 119040, 0, 119120, 0, 119200, 0, 119280, 0, 119360, 0, 119440, 0, 119520, 0, 119600, 0, 119680, 0, 119760, 0, 119840, 0, 119920, 0, 120000, 0, 120080, 0, 120160, 0, 120240, 0, 120320, 0, 120400, 0, 120480, 0, 120560, 0, 120640, 0, 120720, 0, 120800, 0, 120880, 0, 120960, 0, 121040, 0, 121120, 0, 121200, 0, 121280, 0, 121360, 0, 121440, 0, 121520, 0, 121600, 0, 121680, 0, 121760, 0, 121840, 0, 121920, 0, 122000, 0, 122080, 0, 122160, 0, 122240, 0, 122320, 0, 122400, 0, 122480, 0, 122560, 0, 122640, 0, 122720, 0, 122800, 0, 122880, 0, 122960, 0, 123040, 0, 123120, 0, 123200, 0, 123280, 0, 123360, 0, 123440, 0, 123520, 0, 123600, 0, 123680, 0, 123760, 0, 123840, 0, 123920, 0, 124000, 0, 124080, 0, 124160, 0, 124240, 0, 124320, 0, 124400, 0, 124480, 0, 124560, 0, 124640, 0, 124720, 0, 124800, 0, 124880, 0, 124960, 0, 125040, 0, 125120, 0, 125200, 0, 125280, 0, 125360, 0, 125440, 0, 125520, 0, 125600, 0, 125680, 0, 125760, 0, 125840, 0, 125920, 0, 126000, 0, 126080, 0, 126160, 0, 126240, 0, 126320, 0, 126400, 0, 126480, 0, 126560, 0, 126640, 0, 126720, 0, 126800, 0, 126880, 0, 126960, 0, 127040, 0, 127120, 0, 127200, 0, 127280, 0, 127360, 0, 127440, 0, 127520, 0, 127600, 0, 127680, 0, 127760, 0, 127840, 0, 127920, 0, 128000, 0, 128080, 0, 128160, 0, 128240, 0, 128320, 0, 128400, 0, 128480, 0, 128560, 0, 128640, 0, 128720, 0, 128800, 0, 128880, 0, 128960, 0, 129040, 0, 129120, 0, 129200, 0, 129280, 0, 129360, 0, 129440, 0, 129520, 0, 129600, 0, 129680, 0, 129760, 0, 129840, 0, 129920, 0, 130000, 0, 130080, 0, 130160, 0, 130240, 0, 130320, 0, 130400, 0, 130480, 0, 130560, 0, 130640, 0, 130720, 0, 130800, 0, 130880, 0, 130960, 0, 131040, 0, 131120, 0, 131200, 0, 131280, 0, 131360, 0, 131440, 0, 131520, 0, 131600, 0, 131680, 0, 131760, 0, 131840, 0, 131920, 0, 132000, 0, 132080, 0, 132160, 0, 132240, 0, 132320, 0, 132400, 0, 132480, 0, 132560, 0, 132640, 0, 132720, 0, 132800, 0, 132880, 0, 132960, 0, 133040, 0, 133120, 0, 133200, 0, 133280, 0, 133360, 0, 133440, 0, 133520, 0, 133600, 0, 133680, 0, 133760, 0, 133840, 0, 133920, 0, 134000, 0, 134080, 0, 134160, 0, 134240, 0, 134320, 0, 134400, 0, 134480, 0, 134560, 0, 134640, 0, 134720, 0, 134800, 0, 134880, 0, 134960, 0, 135040, 0, 135120, 0, 135200, 0, 135280, 0, 135360, 0, 135440, 0, 135520, 0, 135600, 0, 135680, 0, 135760, 0, 135840, 0, 135920, 0, 136000, 0, 136080, 0, 136160, 0, 136240, 0, 136320, 0, 136400, 0, 136480, 0, 136560, 0, 136640, 0, 136720, 0, 136800, 0, 136880, 0, 136960, 0, 137040, 0, 137120, 0, 137200, 0, 137280, 0, 137360, 0, 137440, 0, 137520, 0, 137600, 0, 137680, 0, 137760, 0, 137840, 0, 137920, 0, 138000, 0, 138080, 0, 138160, 0, 138240, 0, 138320, 0, 138400, 0, 138480, 0, 138560, 0, 138640, 0, 138720, 0, 138800, 0, 138880, 0, 138960, 0, 139040, 0, 139120, 0, 139200, 0, 139280, 0, 139360, 0, 139440, 0, 139520, 0, 139600, 0, 139680, 0, 139760, 0, 139840, 0, 139920, 0, 140000, 0, 140080, 0, 140160, 0, 140240, 0, 140320, 0, 140400, 0, 140480, 0, 140560, 0, 140640, 0, 140720, 0, 140800, 0, 140880, 0, 140960, 0, 141040, 0, 141120, 0, 141200, 0, 141280, 0, 141360, 0, 141440, 0, 141520, 0, 141600, 0, 141680, 0, 141760, 0, 141840, 0, 141920, 0, 142000, 0, 142080, 0, 142160, 0, 142240, 0, 142320, 0, 142400, 0, 142480, 0, 142560, 0, 142640, 0, 142720, 0, 142800, 0, 142880, 0, 142960, 0, 143040, 0, 143120, 0, 143200, 0, 143280, 0, 143360, 0, 143440, 0, 143520, 0, 143600, 0, 143680, 0, 143760, 0, 143840, 0, 143920, 0, 144000, 0, 144080, 0, 144160, 0, 144240, 0, 144320, 0, 144400, 0, 144480, 0, 144560, 0, 144640, 0, 144720, 0, 144800, 0, 144880, 0, 144960, 0, 145040, 0, 145120, 0, 145200, 0, 145280, 0, 145360, 0, 145440, 0, 145520, 0, 145600, 0, 145680, 0, 145760, 0, 145840, 0, 145920, 0, 146000, 0, 146080, 0, 146160, 0, 146240, 0, 146320, 0, 146400, 0, 146480, 0, 146560, 0, 146640, 0, 146720, 0, 146800, 0, 146880, 0, 146960, 0, 147040, 0, 147120, 0, 147200, 0, 147280, 0, 147360, 0, 147440, 0, 147520, 0, 147600, 0, 147680, 0, 147760, 0, 147840, 0, 147920, 0, 148000, 0, 148080, 0, 148160, 0, 148240, 0, 148320, 0, 148400, 0, 148480, 0, 148560, 0, 148640, 0, 148720, 0, 148800, 0, 148880, 0, 148960, 0, 149040, 0, 149120, 0, 149200, 0, 149280, 0, 149360, 0, 149440, 0, 149520, 0, 149600, 0, 149680, 0, 149760, 0, 149840, 0, 149920, 0, 150000, 0, 150080, 0, 150160, 0, 150240, 0, 150320, 0, 150400, 0, 150480, 0, 150560, 0, 150640, 0, 150720, 0, 150800, 0, 150880, 0, 150960, 0, 151040, 0, 151120, 0, 151200, 0, 151280, 0, 151360, 0, 151440, 0, 151520, 0, 151600, 0, 151680, 0, 151760, 0, 151840, 0, 151920, 0, 152000, 0, 152080, 0, 152160, 0, 152240, 0, 152320, 0, 152400, 0, 152480, 0, 152560, 0, 152640, 0, 152720, 0, 152800, 0, 152880, 0, 152960, 0, 153040, 0, 153120, 0, 153200, 0, 153280, 0, 153360, 0, 153440, 0, 153520, 0, 153600, 0, 153680, 0, 153760, 0, 153840, 0, 153920, 0, 154000, 0, 154080, 0, 154160, 0, 154240, 0, 154320, 0, 154400, 0, 154480, 0, 154560, 0, 154640, 0, 154720, 0, 154800, 0, 154880, 0, 154960, 0, 155040, 0, 155120, 0, 155200, 0, 155280, 0, 155360, 0, 155440, 0, 155520, 0, 155600, 0, 155680, 0, 155760, 0, 155840, 0, 155920, 0, 156000, 0, 156080, 0, 156160, 0, 156240, 0, 156320, 0, 156400, 0, 156480, 0, 156560, 0, 156640, 0, 156720, 0, 156800, 0, 156880, 0, 156960, 0, 157040, 0, 157120, 0, 157200, 0, 157280, 0, 157360, 0, 157440, 0, 157520, 0, 157600, 0, 157680, 0, 157760, 0, 157840, 0, 157920, 0, 158000, 0, 158080, 0, 158160, 0, 158240, 0, 158320, 0, 158400, 0, 158480, 0, 158560, 0, 158640, 0, 158720, 0, 158800, 0, 158880, 0, 158960, 0, 159040, 0, 159120, 0, 159200, 0, 159280, 0, 159360, 0, 159440, 0, 159520, 0, 159600, 0, 159680, 0, 159760, 0, 159840, 0, 159920, 0, 159996, 0, 159996, 840, 0, 840)
lane_thickness = 210.0

[node name="MiddleLane" parent="Lanes" index="1" unique_id=108299770]
position = Vector2(0, 500)

[node name="DestructibleGround" parent="Lanes/MiddleLane" index="0" unique_id=633153304]
color = Color(1, 1, 1, 1)
texture = ExtResource("9_100r8")
polygon = PackedVector2Array(0, 0, 20, 0, 40, 0, 60, 0, 80, 0, 100, 0, 120, 0, 140, 0, 160, 0, 180, 0, 200, 0, 220, 0, 240, 0, 260, 0, 280, 0, 300, 0, 320, 0, 340, 0, 360, 0, 380, 0, 400, 0, 420, 0, 440, 0, 460, 0, 480, 0, 500, 0, 520, 0, 540, 0, 560, 0, 580, 0, 600, 0, 620, 0, 640, 0, 660, 0, 680, 0, 700, 0, 720, 0, 740, 0, 760, 0, 780, 0, 800, 0, 820, 0, 840, 0, 860, 0, 880, 0, 900, 0, 920, 0, 940, 0, 960, 0, 980, 0, 1000, 0, 1020, 0, 1040, 0, 1060, 0, 1080, 0, 1100, 0, 1120, 0, 1140, 0, 1160, 0, 1180, 0, 1200, 0, 1220, 0, 1240, 0, 1260, 0, 1280, 0, 1300, 0, 1320, 0, 1340, 0, 1360, 0, 1380, 0, 1400, 0, 1420, 0, 1440, 0, 1460, 0, 1480, 0, 1500, 0, 1520, 0, 1540, 0, 1560, 0, 1580, 0, 1600, 0, 1620, 0, 1640, 0, 1660, 0, 1680, 0, 1700, 0, 1720, 0, 1740, 0, 1760, 0, 1780, 0, 1800, 0, 1820, 0, 1840, 0, 1860, 0, 1880, 0, 1900, 0, 1920, 0, 1940, 0, 1960, 0, 1980, 0, 2000, 0, 2020, 0, 2040, 0, 2060, 0, 2080, 0, 2100, 0, 2120, 0, 2140, 0, 2160, 0, 2180, 0, 2200, 0, 2220, 0, 2240, 0, 2260, 0, 2280, 0, 2300, 0, 2320, 0, 2340, 0, 2360, 0, 2380, 0, 2400, 0, 2420, 0, 2440, 0, 2460, 0, 2480, 0, 2500, 0, 2520, 0, 2540, 0, 2560, 0, 2580, 0, 2600, 0, 2620, 0, 2640, 0, 2660, 0, 2680, 0, 2700, 0, 2720, 0, 2740, 0, 2760, 0, 2780, 0, 2800, 0, 2820, 0, 2840, 0, 2860, 0, 2880, 0, 2900, 0, 2920, 0, 2940, 0, 2960, 0, 2980, 0, 3000, 0, 3020, 0, 3040, 0, 3060, 0, 3080, 0, 3100, 0, 3120, 0, 3140, 0, 3160, 0, 3180, 0, 3200, 0, 3220, 0, 3240, 0, 3260, 0, 3280, 0, 3300, 0, 3320, 0, 3340, 0, 3360, 0, 3380, 0, 3400, 0, 3420, 0, 3440, 0, 3460, 0, 3480, 0, 3500, 0, 3520, 0, 3540, 0, 3560, 0, 3580, 0, 3600, 0, 3620, 0, 3640, 0, 3660, 0, 3680, 0, 3700, 0, 3720, 0, 3740, 0, 3760, 0, 3780, 0, 3800, 0, 3820, 0, 3840, 0, 3860, 0, 3880, 0, 3900, 0, 3920, 0, 3940, 0, 3960, 0, 3980, 0, 4000, 0, 4020, 0, 4040, 0, 4060, 0, 4080, 0, 4100, 0, 4120, 0, 4140, 0, 4160, 0, 4180, 0, 4200, 0, 4220, 0, 4240, 0, 4260, 0, 4280, 0, 4300, 0, 4320, 0, 4340, 0, 4360, 0, 4380, 0, 4400, 0, 4420, 0, 4440, 0, 4460, 0, 4480, 0, 4500, 0, 4520, 0, 4540, 0, 4560, 0, 4580, 0, 4600, 0, 4620, 0, 4640, 0, 4660, 0, 4680, 0, 4700, 0, 4720, 0, 4740, 0, 4760, 0, 4780, 0, 4800, 0, 4820, 0, 4840, 0, 4860, 0, 4880, 0, 4900, 0, 4920, 0, 4940, 0, 4960, 0, 4980, 0, 5000, 0, 5020, 0, 5040, 0, 5060, 0, 5080, 0, 5100, 0, 5120, 0, 5140, 0, 5160, 0, 5180, 0, 5200, 0, 5220, 0, 5240, 0, 5260, 0, 5280, 0, 5300, 0, 5320, 0, 5340, 0, 5360, 0, 5380, 0, 5400, 0, 5420, 0, 5440, 0, 5460, 0, 5480, 0, 5500, 0, 5520, 0, 5540, 0, 5560, 0, 5580, 0, 5600, 0, 5620, 0, 5640, 0, 5660, 0, 5680, 0, 5700, 0, 5720, 0, 5740, 0, 5760, 0, 5780, 0, 5800, 0, 5820, 0, 5840, 0, 5860, 0, 5880, 0, 5900, 0, 5920, 0, 5940, 0, 5960, 0, 5980, 0, 6000, 0, 6020, 0, 6040, 0, 6060, 0, 6080, 0, 6100, 0, 6120, 0, 6140, 0, 6160, 0, 6180, 0, 6200, 0, 6220, 0, 6240, 0, 6260, 0, 6280, 0, 6300, 0, 6320, 0, 6340, 0, 6360, 0, 6380, 0, 6400, 0, 6420, 0, 6440, 0, 6460, 0, 6480, 0, 6500, 0, 6520, 0, 6540, 0, 6560, 0, 6580, 0, 6600, 0, 6620, 0, 6640, 0, 6660, 0, 6680, 0, 6700, 0, 6720, 0, 6740, 0, 6760, 0, 6780, 0, 6800, 0, 6820, 0, 6840, 0, 6860, 0, 6880, 0, 6900, 0, 6920, 0, 6940, 0, 6960, 0, 6980, 0, 7000, 0, 7020, 0, 7040, 0, 7060, 0, 7080, 0, 7100, 0, 7120, 0, 7140, 0, 7160, 0, 7180, 0, 7200, 0, 7220, 0, 7240, 0, 7260, 0, 7280, 0, 7300, 0, 7320, 0, 7340, 0, 7360, 0, 7380, 0, 7400, 0, 7420, 0, 7440, 0, 7460, 0, 7480, 0, 7500, 0, 7520, 0, 7540, 0, 7560, 0, 7580, 0, 7600, 0, 7620, 0, 7640, 0, 7660, 0, 7680, 0, 7700, 0, 7720, 0, 7740, 0, 7760, 0, 7780, 0, 7800, 0, 7820, 0, 7840, 0, 7860, 0, 7880, 0, 7900, 0, 7920, 0, 7940, 0, 7960, 0, 7980, 0, 8000, 0, 8020, 0, 8040, 0, 8060, 0, 8080, 0, 8100, 0, 8120, 0, 8140, 0, 8160, 0, 8180, 0, 8200, 0, 8220, 0, 8240, 0, 8260, 0, 8280, 0, 8300, 0, 8320, 0, 8340, 0, 8360, 0, 8380, 0, 8400, 0, 8420, 0, 8440, 0, 8460, 0, 8480, 0, 8500, 0, 8520, 0, 8540, 0, 8560, 0, 8580, 0, 8600, 0, 8620, 0, 8640, 0, 8660, 0, 8680, 0, 8700, 0, 8720, 0, 8740, 0, 8760, 0, 8780, 0, 8800, 0, 8820, 0, 8840, 0, 8860, 0, 8880, 0, 8900, 0, 8920, 0, 8940, 0, 8960, 0, 8980, 0, 9000, 0, 9020, 0, 9040, 0, 9060, 0, 9080, 0, 9100, 0, 9120, 0, 9140, 0, 9160, 0, 9180, 0, 9200, 0, 9220, 0, 9240, 0, 9260, 0, 9280, 0, 9300, 0, 9320, 0, 9340, 0, 9360, 0, 9380, 0, 9400, 0, 9420, 0, 9440, 0, 9460, 0, 9480, 0, 9500, 0, 9520, 0, 9540, 0, 9560, 0, 9580, 0, 9600, 0, 9620, 0, 9640, 0, 9660, 0, 9680, 0, 9700, 0, 9720, 0, 9740, 0, 9760, 0, 9780, 0, 9800, 0, 9820, 0, 9840, 0, 9860, 0, 9880, 0, 9900, 0, 9920, 0, 9940, 0, 9960, 0, 9980, 0, 10000, 0, 10020, 0, 10040, 0, 10060, 0, 10080, 0, 10100, 0, 10120, 0, 10140, 0, 10160, 0, 10180, 0, 10200, 0, 10220, 0, 10240, 0, 10260, 0, 10280, 0, 10300, 0, 10320, 0, 10340, 0, 10360, 0, 10380, 0, 10400, 0, 10420, 0, 10440, 0, 10460, 0, 10480, 0, 10500, 0, 10520, 0, 10540, 0, 10560, 0, 10580, 0, 10600, 0, 10620, 0, 10640, 0, 10660, 0, 10680, 0, 10700, 0, 10720, 0, 10740, 0, 10760, 0, 10780, 0, 10800, 0, 10820, 0, 10840, 0, 10860, 0, 10880, 0, 10900, 0, 10920, 0, 10940, 0, 10960, 0, 10980, 0, 11000, 0, 11020, 0, 11040, 0, 11060, 0, 11080, 0, 11100, 0, 11120, 0, 11140, 0, 11160, 0, 11180, 0, 11200, 0, 11220, 0, 11240, 0, 11260, 0, 11280, 0, 11300, 0, 11320, 0, 11340, 0, 11360, 0, 11380, 0, 11400, 0, 11420, 0, 11440, 0, 11460, 0, 11480, 0, 11500, 0, 11520, 0, 11540, 0, 11560, 0, 11580, 0, 11600, 0, 11620, 0, 11640, 0, 11660, 0, 11680, 0, 11700, 0, 11720, 0, 11740, 0, 11760, 0, 11780, 0, 11800, 0, 11820, 0, 11840, 0, 11860, 0, 11880, 0, 11900, 0, 11920, 0, 11940, 0, 11960, 0, 11980, 0, 12000, 0, 12020, 0, 12040, 0, 12060, 0, 12080, 0, 12100, 0, 12120, 0, 12140, 0, 12160, 0, 12180, 0, 12200, 0, 12220, 0, 12240, 0, 12260, 0, 12280, 0, 12300, 0, 12320, 0, 12340, 0, 12360, 0, 12380, 0, 12400, 0, 12420, 0, 12440, 0, 12460, 0, 12480, 0, 12500, 0, 12520, 0, 12540, 0, 12560, 0, 12580, 0, 12600, 0, 12620, 0, 12640, 0, 12660, 0, 12680, 0, 12700, 0, 12720, 0, 12740, 0, 12760, 0, 12780, 0, 12800, 0, 12820, 0, 12840, 0, 12860, 0, 12880, 0, 12900, 0, 12920, 0, 12940, 0, 12960, 0, 12980, 0, 13000, 0, 13020, 0, 13040, 0, 13060, 0, 13080, 0, 13100, 0, 13120, 0, 13140, 0, 13160, 0, 13180, 0, 13200, 0, 13220, 0, 13240, 0, 13260, 0, 13280, 0, 13300, 0, 13320, 0, 13340, 0, 13360, 0, 13380, 0, 13400, 0, 13420, 0, 13440, 0, 13460, 0, 13480, 0, 13500, 0, 13520, 0, 13540, 0, 13560, 0, 13580, 0, 13600, 0, 13620, 0, 13640, 0, 13660, 0, 13680, 0, 13700, 0, 13720, 0, 13740, 0, 13760, 0, 13780, 0, 13800, 0, 13820, 0, 13840, 0, 13860, 0, 13880, 0, 13900, 0, 13920, 0, 13940, 0, 13960, 0, 13980, 0, 14000, 0, 14020, 0, 14040, 0, 14060, 0, 14080, 0, 14100, 0, 14120, 0, 14140, 0, 14160, 0, 14180, 0, 14200, 0, 14220, 0, 14240, 0, 14260, 0, 14280, 0, 14300, 0, 14320, 0, 14340, 0, 14360, 0, 14380, 0, 14400, 0, 14420, 0, 14440, 0, 14460, 0, 14480, 0, 14500, 0, 14520, 0, 14540, 0, 14560, 0, 14580, 0, 14600, 0, 14620, 0, 14640, 0, 14660, 0, 14680, 0, 14700, 0, 14720, 0, 14740, 0, 14760, 0, 14780, 0, 14800, 0, 14820, 0, 14840, 0, 14860, 0, 14880, 0, 14900, 0, 14920, 0, 14940, 0, 14960, 0, 14980, 0, 15000, 0, 15020, 0, 15040, 0, 15060, 0, 15080, 0, 15100, 0, 15120, 0, 15140, 0, 15160, 0, 15180, 0, 15200, 0, 15220, 0, 15240, 0, 15260, 0, 15280, 0, 15300, 0, 15320, 0, 15340, 0, 15360, 0, 15380, 0, 15400, 0, 15420, 0, 15440, 0, 15460, 0, 15480, 0, 15500, 0, 15520, 0, 15540, 0, 15560, 0, 15580, 0, 15600, 0, 15620, 0, 15640, 0, 15660, 0, 15680, 0, 15700, 0, 15720, 0, 15740, 0, 15760, 0, 15780, 0, 15800, 0, 15820, 0, 15840, 0, 15860, 0, 15880, 0, 15900, 0, 15920, 0, 15940, 0, 15960, 0, 15980, 0, 16000, 0, 16020, 0, 16040, 0, 16060, 0, 16080, 0, 16100, 0, 16120, 0, 16140, 0, 16160, 0, 16180, 0, 16200, 0, 16220, 0, 16240, 0, 16260, 0, 16280, 0, 16300, 0, 16320, 0, 16340, 0, 16360, 0, 16380, 0, 16400, 0, 16420, 0, 16440, 0, 16460, 0, 16480, 0, 16500, 0, 16520, 0, 16540, 0, 16560, 0, 16580, 0, 16600, 0, 16620, 0, 16640, 0, 16660, 0, 16680, 0, 16700, 0, 16720, 0, 16740, 0, 16760, 0, 16780, 0, 16800, 0, 16820, 0, 16840, 0, 16860, 0, 16880, 0, 16900, 0, 16920, 0, 16940, 0, 16960, 0, 16980, 0, 17000, 0, 17020, 0, 17040, 0, 17060, 0, 17080, 0, 17100, 0, 17120, 0, 17140, 0, 17160, 0, 17180, 0, 17200, 0, 17220, 0, 17240, 0, 17260, 0, 17280, 0, 17300, 0, 17320, 0, 17340, 0, 17360, 0, 17380, 0, 17400, 0, 17420, 0, 17440, 0, 17460, 0, 17480, 0, 17500, 0, 17520, 0, 17540, 0, 17560, 0, 17580, 0, 17600, 0, 17620, 0, 17640, 0, 17660, 0, 17680, 0, 17700, 0, 17720, 0, 17740, 0, 17760, 0, 17780, 0, 17800, 0, 17820, 0, 17840, 0, 17860, 0, 17880, 0, 17900, 0, 17920, 0, 17940, 0, 17960, 0, 17980, 0, 18000, 0, 18020, 0, 18040, 0, 18060, 0, 18080, 0, 18100, 0, 18120, 0, 18140, 0, 18160, 0, 18180, 0, 18200, 0, 18220, 0, 18240, 0, 18260, 0, 18280, 0, 18300, 0, 18320, 0, 18340, 0, 18360, 0, 18380, 0, 18400, 0, 18420, 0, 18440, 0, 18460, 0, 18480, 0, 18500, 0, 18520, 0, 18540, 0, 18560, 0, 18580, 0, 18600, 0, 18620, 0, 18640, 0, 18660, 0, 18680, 0, 18700, 0, 18720, 0, 18740, 0, 18760, 0, 18780, 0, 18800, 0, 18820, 0, 18840, 0, 18860, 0, 18880, 0, 18900, 0, 18920, 0, 18940, 0, 18960, 0, 18980, 0, 19000, 0, 19020, 0, 19040, 0, 19060, 0, 19080, 0, 19100, 0, 19120, 0, 19140, 0, 19160, 0, 19180, 0, 19200, 0, 19220, 0, 19240, 0, 19260, 0, 19280, 0, 19300, 0, 19320, 0, 19340, 0, 19360, 0, 19380, 0, 19400, 0, 19420, 0, 19440, 0, 19460, 0, 19480, 0, 19500, 0, 19520, 0, 19540, 0, 19560, 0, 19580, 0, 19600, 0, 19620, 0, 19640, 0, 19660, 0, 19680, 0, 19700, 0, 19720, 0, 19740, 0, 19760, 0, 19780, 0, 19800, 0, 19820, 0, 19840, 0, 19860, 0, 19880, 0, 19900, 0, 19920, 0, 19940, 0, 19960, 0, 19980, 0, 20000, 0, 20020, 0, 20040, 0, 20060, 0, 20080, 0, 20100, 0, 20120, 0, 20140, 0, 20160, 0, 20180, 0, 20200, 0, 20220, 0, 20240, 0, 20260, 0, 20280, 0, 20300, 0, 20320, 0, 20340, 0, 20360, 0, 20380, 0, 20400, 0, 20420, 0, 20440, 0, 20460, 0, 20480, 0, 20500, 0, 20520, 0, 20540, 0, 20560, 0, 20580, 0, 20600, 0, 20620, 0, 20640, 0, 20660, 0, 20680, 0, 20700, 0, 20720, 0, 20740, 0, 20760, 0, 20780, 0, 20800, 0, 20820, 0, 20840, 0, 20860, 0, 20880, 0, 20900, 0, 20920, 0, 20940, 0, 20960, 0, 20980, 0, 21000, 0, 21020, 0, 21040, 0, 21060, 0, 21080, 0, 21100, 0, 21120, 0, 21140, 0, 21160, 0, 21180, 0, 21200, 0, 21220, 0, 21240, 0, 21260, 0, 21280, 0, 21300, 0, 21320, 0, 21340, 0, 21360, 0, 21380, 0, 21400, 0, 21420, 0, 21440, 0, 21460, 0, 21480, 0, 21500, 0, 21520, 0, 21540, 0, 21560, 0, 21580, 0, 21600, 0, 21620, 0, 21640, 0, 21660, 0, 21680, 0, 21700, 0, 21720, 0, 21740, 0, 21760, 0, 21780, 0, 21800, 0, 21820, 0, 21840, 0, 21860, 0, 21880, 0, 21900, 0, 21920, 0, 21940, 0, 21960, 0, 21980, 0, 22000, 0, 22020, 0, 22040, 0, 22060, 0, 22080, 0, 22100, 0, 22120, 0, 22140, 0, 22160, 0, 22180, 0, 22200, 0, 22220, 0, 22240, 0, 22260, 0, 22280, 0, 22300, 0, 22320, 0, 22340, 0, 22360, 0, 22380, 0, 22400, 0, 22420, 0, 22440, 0, 22460, 0, 22480, 0, 22500, 0, 22520, 0, 22540, 0, 22560, 0, 22580, 0, 22600, 0, 22620, 0, 22640, 0, 22660, 0, 22680, 0, 22700, 0, 22720, 0, 22740, 0, 22760, 0, 22780, 0, 22800, 0, 22820, 0, 22840, 0, 22860, 0, 22880, 0, 22900, 0, 22920, 0, 22940, 0, 22960, 0, 22980, 0, 23000, 0, 23020, 0, 23040, 0, 23060, 0, 23080, 0, 23100, 0, 23120, 0, 23140, 0, 23160, 0, 23180, 0, 23200, 0, 23220, 0, 23240, 0, 23260, 0, 23280, 0, 23300, 0, 23320, 0, 23340, 0, 23360, 0, 23380, 0, 23400, 0, 23420, 0, 23440, 0, 23460, 0, 23480, 0, 23500, 0, 23520, 0, 23540, 0, 23560, 0, 23580, 0, 23600, 0, 23620, 0, 23640, 0, 23660, 0, 23680, 0, 23700, 0, 23720, 0, 23740, 0, 23760, 0, 23780, 0, 23800, 0, 23820, 0, 23840, 0, 23860, 0, 23880, 0, 23900, 0, 23920, 0, 23940, 0, 23960, 0, 23980, 0, 24000, 0, 24020, 0, 24040, 0, 24060, 0, 24080, 0, 24100, 0, 24120, 0, 24140, 0, 24160, 0, 24180, 0, 24200, 0, 24220, 0, 24240, 0, 24260, 0, 24280, 0, 24300, 0, 24320, 0, 24340, 0, 24360, 0, 24380, 0, 24400, 0, 24420, 0, 24440, 0, 24460, 0, 24480, 0, 24500, 0, 24520, 0, 24540, 0, 24560, 0, 24580, 0, 24600, 0, 24620, 0, 24640, 0, 24660, 0, 24680, 0, 24700, 0, 24720, 0, 24740, 0, 24760, 0, 24780, 0, 24800, 0, 24820, 0, 24840, 0, 24860, 0, 24880, 0, 24900, 0, 24920, 0, 24940, 0, 24960, 0, 24980, 0, 25000, 0, 25020, 0, 25040, 0, 25060, 0, 25080, 0, 25100, 0, 25120, 0, 25140, 0, 25160, 0, 25180, 0, 25200, 0, 25220, 0, 25240, 0, 25260, 0, 25280, 0, 25300, 0, 25320, 0, 25340, 0, 25360, 0, 25380, 0, 25400, 0, 25420, 0, 25440, 0, 25460, 0, 25480, 0, 25500, 0, 25520, 0, 25540, 0, 25560, 0, 25580, 0, 25600, 0, 25620, 0, 25640, 0, 25660, 0, 25680, 0, 25700, 0, 25720, 0, 25740, 0, 25760, 0, 25780, 0, 25800, 0, 25820, 0, 25840, 0, 25860, 0, 25880, 0, 25900, 0, 25920, 0, 25940, 0, 25960, 0, 25980, 0, 26000, 0, 26020, 0, 26040, 0, 26060, 0, 26080, 0, 26100, 0, 26120, 0, 26140, 0, 26160, 0, 26180, 0, 26200, 0, 26220, 0, 26240, 0, 26260, 0, 26280, 0, 26300, 0, 26320, 0, 26340, 0, 26360, 0, 26380, 0, 26400, 0, 26420, 0, 26440, 0, 26460, 0, 26480, 0, 26500, 0, 26520, 0, 26540, 0, 26560, 0, 26580, 0, 26600, 0, 26620, 0, 26640, 0, 26660, 0, 26680, 0, 26700, 0, 26720, 0, 26740, 0, 26760, 0, 26780, 0, 26800, 0, 26820, 0, 26840, 0, 26860, 0, 26880, 0, 26900, 0, 26920, 0, 26940, 0, 26960, 0, 26980, 0, 27000, 0, 27020, 0, 27040, 0, 27060, 0, 27080, 0, 27100, 0, 27120, 0, 27140, 0, 27160, 0, 27180, 0, 27200, 0, 27220, 0, 27240, 0, 27260, 0, 27280, 0, 27300, 0, 27320, 0, 27340, 0, 27360, 0, 27380, 0, 27400, 0, 27420, 0, 27440, 0, 27460, 0, 27480, 0, 27500, 0, 27520, 0, 27540, 0, 27560, 0, 27580, 0, 27600, 0, 27620, 0, 27640, 0, 27660, 0, 27680, 0, 27700, 0, 27720, 0, 27740, 0, 27760, 0, 27780, 0, 27800, 0, 27820, 0, 27840, 0, 27860, 0, 27880, 0, 27900, 0, 27920, 0, 27940, 0, 27960, 0, 27980, 0, 28000, 0, 28020, 0, 28040, 0, 28060, 0, 28080, 0, 28100, 0, 28120, 0, 28140, 0, 28160, 0, 28180, 0, 28200, 0, 28220, 0, 28240, 0, 28260, 0, 28280, 0, 28300, 0, 28320, 0, 28340, 0, 28360, 0, 28380, 0, 28400, 0, 28420, 0, 28440, 0, 28460, 0, 28480, 0, 28500, 0, 28520, 0, 28540, 0, 28560, 0, 28580, 0, 28600, 0, 28620, 0, 28640, 0, 28660, 0, 28680, 0, 28700, 0, 28720, 0, 28740, 0, 28760, 0, 28780, 0, 28800, 0, 28820, 0, 28840, 0, 28860, 0, 28880, 0, 28900, 0, 28920, 0, 28940, 0, 28960, 0, 28980, 0, 29000, 0, 29020, 0, 29040, 0, 29060, 0, 29080, 0, 29100, 0, 29120, 0, 29140, 0, 29160, 0, 29180, 0, 29200, 0, 29220, 0, 29240, 0, 29260, 0, 29280, 0, 29300, 0, 29320, 0, 29340, 0, 29360, 0, 29380, 0, 29400, 0, 29420, 0, 29440, 0, 29460, 0, 29480, 0, 29500, 0, 29520, 0, 29540, 0, 29560, 0, 29580, 0, 29600, 0, 29620, 0, 29640, 0, 29660, 0, 29680, 0, 29700, 0, 29720, 0, 29740, 0, 29760, 0, 29780, 0, 29800, 0, 29820, 0, 29840, 0, 29860, 0, 29880, 0, 29900, 0, 29920, 0, 29940, 0, 29960, 0, 29980, 0, 30000, 0, 30020, 0, 30040, 0, 30060, 0, 30080, 0, 30100, 0, 30120, 0, 30140, 0, 30160, 0, 30180, 0, 30200, 0, 30220, 0, 30240, 0, 30260, 0, 30280, 0, 30300, 0, 30320, 0, 30340, 0, 30360, 0, 30380, 0, 30400, 0, 30420, 0, 30440, 0, 30460, 0, 30480, 0, 30500, 0, 30520, 0, 30540, 0, 30560, 0, 30580, 0, 30600, 0, 30620, 0, 30640, 0, 30660, 0, 30680, 0, 30700, 0, 30720, 0, 30740, 0, 30760, 0, 30780, 0, 30800, 0, 30820, 0, 30840, 0, 30860, 0, 30880, 0, 30900, 0, 30920, 0, 30940, 0, 30960, 0, 30980, 0, 31000, 0, 31020, 0, 31040, 0, 31060, 0, 31080, 0, 31100, 0, 31120, 0, 31140, 0, 31160, 0, 31180, 0, 31200, 0, 31220, 0, 31240, 0, 31260, 0, 31280, 0, 31300, 0, 31320, 0, 31340, 0, 31360, 0, 31380, 0, 31400, 0, 31420, 0, 31440, 0, 31460, 0, 31480, 0, 31500, 0, 31520, 0, 31540, 0, 31560, 0, 31580, 0, 31600, 0, 31620, 0, 31640, 0, 31660, 0, 31680, 0, 31700, 0, 31720, 0, 31740, 0, 31760, 0, 31780, 0, 31800, 0, 31820, 0, 31840, 0, 31860, 0, 31880, 0, 31900, 0, 31920, 0, 31940, 0, 31960, 0, 31980, 0, 32000, 0, 32020, 0, 32040, 0, 32060, 0, 32080, 0, 32100, 0, 32120, 0, 32140, 0, 32160, 0, 32180, 0, 32200, 0, 32220, 0, 32240, 0, 32260, 0, 32280, 0, 32300, 0, 32320, 0, 32340, 0, 32360, 0, 32380, 0, 32400, 0, 32420, 0, 32440, 0, 32460, 0, 32480, 0, 32500, 0, 32520, 0, 32540, 0, 32560, 0, 32580, 0, 32600, 0, 32620, 0, 32640, 0, 32660, 0, 32680, 0, 32700, 0, 32720, 0, 32740, 0, 32760, 0, 32780, 0, 32800, 0, 32820, 0, 32840, 0, 32860, 0, 32880, 0, 32900, 0, 32920, 0, 32940, 0, 32960, 0, 32980, 0, 33000, 0, 33020, 0, 33040, 0, 33060, 0, 33080, 0, 33100, 0, 33120, 0, 33140, 0, 33160, 0, 33180, 0, 33200, 0, 33220, 0, 33240, 0, 33260, 0, 33280, 0, 33300, 0, 33320, 0, 33340, 0, 33360, 0, 33380, 0, 33400, 0, 33420, 0, 33440, 0, 33460, 0, 33480, 0, 33500, 0, 33520, 0, 33540, 0, 33560, 0, 33580, 0, 33600, 0, 33620, 0, 33640, 0, 33660, 0, 33680, 0, 33700, 0, 33720, 0, 33740, 0, 33760, 0, 33780, 0, 33800, 0, 33820, 0, 33840, 0, 33860, 0, 33880, 0, 33900, 0, 33920, 0, 33940, 0, 33960, 0, 33980, 0, 34000, 0, 34020, 0, 34040, 0, 34060, 0, 34080, 0, 34100, 0, 34120, 0, 34140, 0, 34160, 0, 34180, 0, 34200, 0, 34220, 0, 34240, 0, 34260, 0, 34280, 0, 34300, 0, 34320, 0, 34340, 0, 34360, 0, 34380, 0, 34400, 0, 34420, 0, 34440, 0, 34460, 0, 34480, 0, 34500, 0, 34520, 0, 34540, 0, 34560, 0, 34580, 0, 34600, 0, 34620, 0, 34640, 0, 34660, 0, 34680, 0, 34700, 0, 34720, 0, 34740, 0, 34760, 0, 34780, 0, 34800, 0, 34820, 0, 34840, 0, 34860, 0, 34880, 0, 34900, 0, 34920, 0, 34940, 0, 34960, 0, 34980, 0, 35000, 0, 35020, 0, 35040, 0, 35060, 0, 35080, 0, 35100, 0, 35120, 0, 35140, 0, 35160, 0, 35180, 0, 35200, 0, 35220, 0, 35240, 0, 35260, 0, 35280, 0, 35300, 0, 35320, 0, 35340, 0, 35360, 0, 35380, 0, 35400, 0, 35420, 0, 35440, 0, 35460, 0, 35480, 0, 35500, 0, 35520, 0, 35540, 0, 35560, 0, 35580, 0, 35600, 0, 35620, 0, 35640, 0, 35660, 0, 35680, 0, 35700, 0, 35720, 0, 35740, 0, 35760, 0, 35780, 0, 35800, 0, 35820, 0, 35840, 0, 35860, 0, 35880, 0, 35900, 0, 35920, 0, 35940, 0, 35960, 0, 35980, 0, 36000, 0, 36020, 0, 36040, 0, 36060, 0, 36080, 0, 36100, 0, 36120, 0, 36140, 0, 36160, 0, 36180, 0, 36200, 0, 36220, 0, 36240, 0, 36260, 0, 36280, 0, 36300, 0, 36320, 0, 36340, 0, 36360, 0, 36380, 0, 36400, 0, 36420, 0, 36440, 0, 36460, 0, 36480, 0, 36500, 0, 36520, 0, 36540, 0, 36560, 0, 36580, 0, 36600, 0, 36620, 0, 36640, 0, 36660, 0, 36680, 0, 36700, 0, 36720, 0, 36740, 0, 36760, 0, 36780, 0, 36800, 0, 36820, 0, 36840, 0, 36860, 0, 36880, 0, 36900, 0, 36920, 0, 36940, 0, 36960, 0, 36980, 0, 37000, 0, 37020, 0, 37040, 0, 37060, 0, 37080, 0, 37100, 0, 37120, 0, 37140, 0, 37160, 0, 37180, 0, 37200, 0, 37220, 0, 37240, 0, 37260, 0, 37280, 0, 37300, 0, 37320, 0, 37340, 0, 37360, 0, 37380, 0, 37400, 0, 37420, 0, 37440, 0, 37460, 0, 37480, 0, 37500, 0, 37520, 0, 37540, 0, 37560, 0, 37580, 0, 37600, 0, 37620, 0, 37640, 0, 37660, 0, 37680, 0, 37700, 0, 37720, 0, 37740, 0, 37760, 0, 37780, 0, 37800, 0, 37820, 0, 37840, 0, 37860, 0, 37880, 0, 37900, 0, 37920, 0, 37940, 0, 37960, 0, 37980, 0, 38000, 0, 38020, 0, 38040, 0, 38060, 0, 38080, 0, 38100, 0, 38120, 0, 38140, 0, 38160, 0, 38180, 0, 38200, 0, 38220, 0, 38240, 0, 38260, 0, 38280, 0, 38300, 0, 38320, 0, 38340, 0, 38360, 0, 38380, 0, 38400, 0, 38420, 0, 38440, 0, 38460, 0, 38480, 0, 38500, 0, 38520, 0, 38540, 0, 38560, 0, 38580, 0, 38600, 0, 38620, 0, 38640, 0, 38660, 0, 38680, 0, 38700, 0, 38720, 0, 38740, 0, 38760, 0, 38780, 0, 38800, 0, 38820, 0, 38840, 0, 38860, 0, 38880, 0, 38900, 0, 38920, 0, 38940, 0, 38960, 0, 38980, 0, 39000, 0, 39020, 0, 39040, 0, 39060, 0, 39080, 0, 39100, 0, 39120, 0, 39140, 0, 39160, 0, 39180, 0, 39200, 0, 39220, 0, 39240, 0, 39260, 0, 39280, 0, 39300, 0, 39320, 0, 39340, 0, 39360, 0, 39380, 0, 39400, 0, 39420, 0, 39440, 0, 39460, 0, 39480, 0, 39500, 0, 39520, 0, 39540, 0, 39560, 0, 39580, 0, 39600, 0, 39620, 0, 39640, 0, 39660, 0, 39680, 0, 39700, 0, 39720, 0, 39740, 0, 39760, 0, 39780, 0, 39800, 0, 39820, 0, 39840, 0, 39860, 0, 39880, 0, 39900, 0, 39920, 0, 39940, 0, 39960, 0, 39980, 0, 39999, 0, 39999, 240, 0, 240)
uv = PackedVector2Array(0, 0, 80, 0, 160, 0, 240, 0, 320, 0, 400, 0, 480, 0, 560, 0, 640, 0, 720, 0, 800, 0, 880, 0, 960, 0, 1040, 0, 1120, 0, 1200, 0, 1280, 0, 1360, 0, 1440, 0, 1520, 0, 1600, 0, 1680, 0, 1760, 0, 1840, 0, 1920, 0, 2000, 0, 2080, 0, 2160, 0, 2240, 0, 2320, 0, 2400, 0, 2480, 0, 2560, 0, 2640, 0, 2720, 0, 2800, 0, 2880, 0, 2960, 0, 3040, 0, 3120, 0, 3200, 0, 3280, 0, 3360, 0, 3440, 0, 3520, 0, 3600, 0, 3680, 0, 3760, 0, 3840, 0, 3920, 0, 4000, 0, 4080, 0, 4160, 0, 4240, 0, 4320, 0, 4400, 0, 4480, 0, 4560, 0, 4640, 0, 4720, 0, 4800, 0, 4880, 0, 4960, 0, 5040, 0, 5120, 0, 5200, 0, 5280, 0, 5360, 0, 5440, 0, 5520, 0, 5600, 0, 5680, 0, 5760, 0, 5840, 0, 5920, 0, 6000, 0, 6080, 0, 6160, 0, 6240, 0, 6320, 0, 6400, 0, 6480, 0, 6560, 0, 6640, 0, 6720, 0, 6800, 0, 6880, 0, 6960, 0, 7040, 0, 7120, 0, 7200, 0, 7280, 0, 7360, 0, 7440, 0, 7520, 0, 7600, 0, 7680, 0, 7760, 0, 7840, 0, 7920, 0, 8000, 0, 8080, 0, 8160, 0, 8240, 0, 8320, 0, 8400, 0, 8480, 0, 8560, 0, 8640, 0, 8720, 0, 8800, 0, 8880, 0, 8960, 0, 9040, 0, 9120, 0, 9200, 0, 9280, 0, 9360, 0, 9440, 0, 9520, 0, 9600, 0, 9680, 0, 9760, 0, 9840, 0, 9920, 0, 10000, 0, 10080, 0, 10160, 0, 10240, 0, 10320, 0, 10400, 0, 10480, 0, 10560, 0, 10640, 0, 10720, 0, 10800, 0, 10880, 0, 10960, 0, 11040, 0, 11120, 0, 11200, 0, 11280, 0, 11360, 0, 11440, 0, 11520, 0, 11600, 0, 11680, 0, 11760, 0, 11840, 0, 11920, 0, 12000, 0, 12080, 0, 12160, 0, 12240, 0, 12320, 0, 12400, 0, 12480, 0, 12560, 0, 12640, 0, 12720, 0, 12800, 0, 12880, 0, 12960, 0, 13040, 0, 13120, 0, 13200, 0, 13280, 0, 13360, 0, 13440, 0, 13520, 0, 13600, 0, 13680, 0, 13760, 0, 13840, 0, 13920, 0, 14000, 0, 14080, 0, 14160, 0, 14240, 0, 14320, 0, 14400, 0, 14480, 0, 14560, 0, 14640, 0, 14720, 0, 14800, 0, 14880, 0, 14960, 0, 15040, 0, 15120, 0, 15200, 0, 15280, 0, 15360, 0, 15440, 0, 15520, 0, 15600, 0, 15680, 0, 15760, 0, 15840, 0, 15920, 0, 16000, 0, 16080, 0, 16160, 0, 16240, 0, 16320, 0, 16400, 0, 16480, 0, 16560, 0, 16640, 0, 16720, 0, 16800, 0, 16880, 0, 16960, 0, 17040, 0, 17120, 0, 17200, 0, 17280, 0, 17360, 0, 17440, 0, 17520, 0, 17600, 0, 17680, 0, 17760, 0, 17840, 0, 17920, 0, 18000, 0, 18080, 0, 18160, 0, 18240, 0, 18320, 0, 18400, 0, 18480, 0, 18560, 0, 18640, 0, 18720, 0, 18800, 0, 18880, 0, 18960, 0, 19040, 0, 19120, 0, 19200, 0, 19280, 0, 19360, 0, 19440, 0, 19520, 0, 19600, 0, 19680, 0, 19760, 0, 19840, 0, 19920, 0, 20000, 0, 20080, 0, 20160, 0, 20240, 0, 20320, 0, 20400, 0, 20480, 0, 20560, 0, 20640, 0, 20720, 0, 20800, 0, 20880, 0, 20960, 0, 21040, 0, 21120, 0, 21200, 0, 21280, 0, 21360, 0, 21440, 0, 21520, 0, 21600, 0, 21680, 0, 21760, 0, 21840, 0, 21920, 0, 22000, 0, 22080, 0, 22160, 0, 22240, 0, 22320, 0, 22400, 0, 22480, 0, 22560, 0, 22640, 0, 22720, 0, 22800, 0, 22880, 0, 22960, 0, 23040, 0, 23120, 0, 23200, 0, 23280, 0, 23360, 0, 23440, 0, 23520, 0, 23600, 0, 23680, 0, 23760, 0, 23840, 0, 23920, 0, 24000, 0, 24080, 0, 24160, 0, 24240, 0, 24320, 0, 24400, 0, 24480, 0, 24560, 0, 24640, 0, 24720, 0, 24800, 0, 24880, 0, 24960, 0, 25040, 0, 25120, 0, 25200, 0, 25280, 0, 25360, 0, 25440, 0, 25520, 0, 25600, 0, 25680, 0, 25760, 0, 25840, 0, 25920, 0, 26000, 0, 26080, 0, 26160, 0, 26240, 0, 26320, 0, 26400, 0, 26480, 0, 26560, 0, 26640, 0, 26720, 0, 26800, 0, 26880, 0, 26960, 0, 27040, 0, 27120, 0, 27200, 0, 27280, 0, 27360, 0, 27440, 0, 27520, 0, 27600, 0, 27680, 0, 27760, 0, 27840, 0, 27920, 0, 28000, 0, 28080, 0, 28160, 0, 28240, 0, 28320, 0, 28400, 0, 28480, 0, 28560, 0, 28640, 0, 28720, 0, 28800, 0, 28880, 0, 28960, 0, 29040, 0, 29120, 0, 29200, 0, 29280, 0, 29360, 0, 29440, 0, 29520, 0, 29600, 0, 29680, 0, 29760, 0, 29840, 0, 29920, 0, 30000, 0, 30080, 0, 30160, 0, 30240, 0, 30320, 0, 30400, 0, 30480, 0, 30560, 0, 30640, 0, 30720, 0, 30800, 0, 30880, 0, 30960, 0, 31040, 0, 31120, 0, 31200, 0, 31280, 0, 31360, 0, 31440, 0, 31520, 0, 31600, 0, 31680, 0, 31760, 0, 31840, 0, 31920, 0, 32000, 0, 32080, 0, 32160, 0, 32240, 0, 32320, 0, 32400, 0, 32480, 0, 32560, 0, 32640, 0, 32720, 0, 32800, 0, 32880, 0, 32960, 0, 33040, 0, 33120, 0, 33200, 0, 33280, 0, 33360, 0, 33440, 0, 33520, 0, 33600, 0, 33680, 0, 33760, 0, 33840, 0, 33920, 0, 34000, 0, 34080, 0, 34160, 0, 34240, 0, 34320, 0, 34400, 0, 34480, 0, 34560, 0, 34640, 0, 34720, 0, 34800, 0, 34880, 0, 34960, 0, 35040, 0, 35120, 0, 35200, 0, 35280, 0, 35360, 0, 35440, 0, 35520, 0, 35600, 0, 35680, 0, 35760, 0, 35840, 0, 35920, 0, 36000, 0, 36080, 0, 36160, 0, 36240, 0, 36320, 0, 36400, 0, 36480, 0, 36560, 0, 36640, 0, 36720, 0, 36800, 0, 36880, 0, 36960, 0, 37040, 0, 37120, 0, 37200, 0, 37280, 0, 37360, 0, 37440, 0, 37520, 0, 37600, 0, 37680, 0, 37760, 0, 37840, 0, 37920, 0, 38000, 0, 38080, 0, 38160, 0, 38240, 0, 38320, 0, 38400, 0, 38480, 0, 38560, 0, 38640, 0, 38720, 0, 38800, 0, 38880, 0, 38960, 0, 39040, 0, 39120, 0, 39200, 0, 39280, 0, 39360, 0, 39440, 0, 39520, 0, 39600, 0, 39680, 0, 39760, 0, 39840, 0, 39920, 0, 40000, 0, 40080, 0, 40160, 0, 40240, 0, 40320, 0, 40400, 0, 40480, 0, 40560, 0, 40640, 0, 40720, 0, 40800, 0, 40880, 0, 40960, 0, 41040, 0, 41120, 0, 41200, 0, 41280, 0, 41360, 0, 41440, 0, 41520, 0, 41600, 0, 41680, 0, 41760, 0, 41840, 0, 41920, 0, 42000, 0, 42080, 0, 42160, 0, 42240, 0, 42320, 0, 42400, 0, 42480, 0, 42560, 0, 42640, 0, 42720, 0, 42800, 0, 42880, 0, 42960, 0, 43040, 0, 43120, 0, 43200, 0, 43280, 0, 43360, 0, 43440, 0, 43520, 0, 43600, 0, 43680, 0, 43760, 0, 43840, 0, 43920, 0, 44000, 0, 44080, 0, 44160, 0, 44240, 0, 44320, 0, 44400, 0, 44480, 0, 44560, 0, 44640, 0, 44720, 0, 44800, 0, 44880, 0, 44960, 0, 45040, 0, 45120, 0, 45200, 0, 45280, 0, 45360, 0, 45440, 0, 45520, 0, 45600, 0, 45680, 0, 45760, 0, 45840, 0, 45920, 0, 46000, 0, 46080, 0, 46160, 0, 46240, 0, 46320, 0, 46400, 0, 46480, 0, 46560, 0, 46640, 0, 46720, 0, 46800, 0, 46880, 0, 46960, 0, 47040, 0, 47120, 0, 47200, 0, 47280, 0, 47360, 0, 47440, 0, 47520, 0, 47600, 0, 47680, 0, 47760, 0, 47840, 0, 47920, 0, 48000, 0, 48080, 0, 48160, 0, 48240, 0, 48320, 0, 48400, 0, 48480, 0, 48560, 0, 48640, 0, 48720, 0, 48800, 0, 48880, 0, 48960, 0, 49040, 0, 49120, 0, 49200, 0, 49280, 0, 49360, 0, 49440, 0, 49520, 0, 49600, 0, 49680, 0, 49760, 0, 49840, 0, 49920, 0, 50000, 0, 50080, 0, 50160, 0, 50240, 0, 50320, 0, 50400, 0, 50480, 0, 50560, 0, 50640, 0, 50720, 0, 50800, 0, 50880, 0, 50960, 0, 51040, 0, 51120, 0, 51200, 0, 51280, 0, 51360, 0, 51440, 0, 51520, 0, 51600, 0, 51680, 0, 51760, 0, 51840, 0, 51920, 0, 52000, 0, 52080, 0, 52160, 0, 52240, 0, 52320, 0, 52400, 0, 52480, 0, 52560, 0, 52640, 0, 52720, 0, 52800, 0, 52880, 0, 52960, 0, 53040, 0, 53120, 0, 53200, 0, 53280, 0, 53360, 0, 53440, 0, 53520, 0, 53600, 0, 53680, 0, 53760, 0, 53840, 0, 53920, 0, 54000, 0, 54080, 0, 54160, 0, 54240, 0, 54320, 0, 54400, 0, 54480, 0, 54560, 0, 54640, 0, 54720, 0, 54800, 0, 54880, 0, 54960, 0, 55040, 0, 55120, 0, 55200, 0, 55280, 0, 55360, 0, 55440, 0, 55520, 0, 55600, 0, 55680, 0, 55760, 0, 55840, 0, 55920, 0, 56000, 0, 56080, 0, 56160, 0, 56240, 0, 56320, 0, 56400, 0, 56480, 0, 56560, 0, 56640, 0, 56720, 0, 56800, 0, 56880, 0, 56960, 0, 57040, 0, 57120, 0, 57200, 0, 57280, 0, 57360, 0, 57440, 0, 57520, 0, 57600, 0, 57680, 0, 57760, 0, 57840, 0, 57920, 0, 58000, 0, 58080, 0, 58160, 0, 58240, 0, 58320, 0, 58400, 0, 58480, 0, 58560, 0, 58640, 0, 58720, 0, 58800, 0, 58880, 0, 58960, 0, 59040, 0, 59120, 0, 59200, 0, 59280, 0, 59360, 0, 59440, 0, 59520, 0, 59600, 0, 59680, 0, 59760, 0, 59840, 0, 59920, 0, 60000, 0, 60080, 0, 60160, 0, 60240, 0, 60320, 0, 60400, 0, 60480, 0, 60560, 0, 60640, 0, 60720, 0, 60800, 0, 60880, 0, 60960, 0, 61040, 0, 61120, 0, 61200, 0, 61280, 0, 61360, 0, 61440, 0, 61520, 0, 61600, 0, 61680, 0, 61760, 0, 61840, 0, 61920, 0, 62000, 0, 62080, 0, 62160, 0, 62240, 0, 62320, 0, 62400, 0, 62480, 0, 62560, 0, 62640, 0, 62720, 0, 62800, 0, 62880, 0, 62960, 0, 63040, 0, 63120, 0, 63200, 0, 63280, 0, 63360, 0, 63440, 0, 63520, 0, 63600, 0, 63680, 0, 63760, 0, 63840, 0, 63920, 0, 64000, 0, 64080, 0, 64160, 0, 64240, 0, 64320, 0, 64400, 0, 64480, 0, 64560, 0, 64640, 0, 64720, 0, 64800, 0, 64880, 0, 64960, 0, 65040, 0, 65120, 0, 65200, 0, 65280, 0, 65360, 0, 65440, 0, 65520, 0, 65600, 0, 65680, 0, 65760, 0, 65840, 0, 65920, 0, 66000, 0, 66080, 0, 66160, 0, 66240, 0, 66320, 0, 66400, 0, 66480, 0, 66560, 0, 66640, 0, 66720, 0, 66800, 0, 66880, 0, 66960, 0, 67040, 0, 67120, 0, 67200, 0, 67280, 0, 67360, 0, 67440, 0, 67520, 0, 67600, 0, 67680, 0, 67760, 0, 67840, 0, 67920, 0, 68000, 0, 68080, 0, 68160, 0, 68240, 0, 68320, 0, 68400, 0, 68480, 0, 68560, 0, 68640, 0, 68720, 0, 68800, 0, 68880, 0, 68960, 0, 69040, 0, 69120, 0, 69200, 0, 69280, 0, 69360, 0, 69440, 0, 69520, 0, 69600, 0, 69680, 0, 69760, 0, 69840, 0, 69920, 0, 70000, 0, 70080, 0, 70160, 0, 70240, 0, 70320, 0, 70400, 0, 70480, 0, 70560, 0, 70640, 0, 70720, 0, 70800, 0, 70880, 0, 70960, 0, 71040, 0, 71120, 0, 71200, 0, 71280, 0, 71360, 0, 71440, 0, 71520, 0, 71600, 0, 71680, 0, 71760, 0, 71840, 0, 71920, 0, 72000, 0, 72080, 0, 72160, 0, 72240, 0, 72320, 0, 72400, 0, 72480, 0, 72560, 0, 72640, 0, 72720, 0, 72800, 0, 72880, 0, 72960, 0, 73040, 0, 73120, 0, 73200, 0, 73280, 0, 73360, 0, 73440, 0, 73520, 0, 73600, 0, 73680, 0, 73760, 0, 73840, 0, 73920, 0, 74000, 0, 74080, 0, 74160, 0, 74240, 0, 74320, 0, 74400, 0, 74480, 0, 74560, 0, 74640, 0, 74720, 0, 74800, 0, 74880, 0, 74960, 0, 75040, 0, 75120, 0, 75200, 0, 75280, 0, 75360, 0, 75440, 0, 75520, 0, 75600, 0, 75680, 0, 75760, 0, 75840, 0, 75920, 0, 76000, 0, 76080, 0, 76160, 0, 76240, 0, 76320, 0, 76400, 0, 76480, 0, 76560, 0, 76640, 0, 76720, 0, 76800, 0, 76880, 0, 76960, 0, 77040, 0, 77120, 0, 77200, 0, 77280, 0, 77360, 0, 77440, 0, 77520, 0, 77600, 0, 77680, 0, 77760, 0, 77840, 0, 77920, 0, 78000, 0, 78080, 0, 78160, 0, 78240, 0, 78320, 0, 78400, 0, 78480, 0, 78560, 0, 78640, 0, 78720, 0, 78800, 0, 78880, 0, 78960, 0, 79040, 0, 79120, 0, 79200, 0, 79280, 0, 79360, 0, 79440, 0, 79520, 0, 79600, 0, 79680, 0, 79760, 0, 79840, 0, 79920, 0, 80000, 0, 80080, 0, 80160, 0, 80240, 0, 80320, 0, 80400, 0, 80480, 0, 80560, 0, 80640, 0, 80720, 0, 80800, 0, 80880, 0, 80960, 0, 81040, 0, 81120, 0, 81200, 0, 81280, 0, 81360, 0, 81440, 0, 81520, 0, 81600, 0, 81680, 0, 81760, 0, 81840, 0, 81920, 0, 82000, 0, 82080, 0, 82160, 0, 82240, 0, 82320, 0, 82400, 0, 82480, 0, 82560, 0, 82640, 0, 82720, 0, 82800, 0, 82880, 0, 82960, 0, 83040, 0, 83120, 0, 83200, 0, 83280, 0, 83360, 0, 83440, 0, 83520, 0, 83600, 0, 83680, 0, 83760, 0, 83840, 0, 83920, 0, 84000, 0, 84080, 0, 84160, 0, 84240, 0, 84320, 0, 84400, 0, 84480, 0, 84560, 0, 84640, 0, 84720, 0, 84800, 0, 84880, 0, 84960, 0, 85040, 0, 85120, 0, 85200, 0, 85280, 0, 85360, 0, 85440, 0, 85520, 0, 85600, 0, 85680, 0, 85760, 0, 85840, 0, 85920, 0, 86000, 0, 86080, 0, 86160, 0, 86240, 0, 86320, 0, 86400, 0, 86480, 0, 86560, 0, 86640, 0, 86720, 0, 86800, 0, 86880, 0, 86960, 0, 87040, 0, 87120, 0, 87200, 0, 87280, 0, 87360, 0, 87440, 0, 87520, 0, 87600, 0, 87680, 0, 87760, 0, 87840, 0, 87920, 0, 88000, 0, 88080, 0, 88160, 0, 88240, 0, 88320, 0, 88400, 0, 88480, 0, 88560, 0, 88640, 0, 88720, 0, 88800, 0, 88880, 0, 88960, 0, 89040, 0, 89120, 0, 89200, 0, 89280, 0, 89360, 0, 89440, 0, 89520, 0, 89600, 0, 89680, 0, 89760, 0, 89840, 0, 89920, 0, 90000, 0, 90080, 0, 90160, 0, 90240, 0, 90320, 0, 90400, 0, 90480, 0, 90560, 0, 90640, 0, 90720, 0, 90800, 0, 90880, 0, 90960, 0, 91040, 0, 91120, 0, 91200, 0, 91280, 0, 91360, 0, 91440, 0, 91520, 0, 91600, 0, 91680, 0, 91760, 0, 91840, 0, 91920, 0, 92000, 0, 92080, 0, 92160, 0, 92240, 0, 92320, 0, 92400, 0, 92480, 0, 92560, 0, 92640, 0, 92720, 0, 92800, 0, 92880, 0, 92960, 0, 93040, 0, 93120, 0, 93200, 0, 93280, 0, 93360, 0, 93440, 0, 93520, 0, 93600, 0, 93680, 0, 93760, 0, 93840, 0, 93920, 0, 94000, 0, 94080, 0, 94160, 0, 94240, 0, 94320, 0, 94400, 0, 94480, 0, 94560, 0, 94640, 0, 94720, 0, 94800, 0, 94880, 0, 94960, 0, 95040, 0, 95120, 0, 95200, 0, 95280, 0, 95360, 0, 95440, 0, 95520, 0, 95600, 0, 95680, 0, 95760, 0, 95840, 0, 95920, 0, 96000, 0, 96080, 0, 96160, 0, 96240, 0, 96320, 0, 96400, 0, 96480, 0, 96560, 0, 96640, 0, 96720, 0, 96800, 0, 96880, 0, 96960, 0, 97040, 0, 97120, 0, 97200, 0, 97280, 0, 97360, 0, 97440, 0, 97520, 0, 97600, 0, 97680, 0, 97760, 0, 97840, 0, 97920, 0, 98000, 0, 98080, 0, 98160, 0, 98240, 0, 98320, 0, 98400, 0, 98480, 0, 98560, 0, 98640, 0, 98720, 0, 98800, 0, 98880, 0, 98960, 0, 99040, 0, 99120, 0, 99200, 0, 99280, 0, 99360, 0, 99440, 0, 99520, 0, 99600, 0, 99680, 0, 99760, 0, 99840, 0, 99920, 0, 100000, 0, 100080, 0, 100160, 0, 100240, 0, 100320, 0, 100400, 0, 100480, 0, 100560, 0, 100640, 0, 100720, 0, 100800, 0, 100880, 0, 100960, 0, 101040, 0, 101120, 0, 101200, 0, 101280, 0, 101360, 0, 101440, 0, 101520, 0, 101600, 0, 101680, 0, 101760, 0, 101840, 0, 101920, 0, 102000, 0, 102080, 0, 102160, 0, 102240, 0, 102320, 0, 102400, 0, 102480, 0, 102560, 0, 102640, 0, 102720, 0, 102800, 0, 102880, 0, 102960, 0, 103040, 0, 103120, 0, 103200, 0, 103280, 0, 103360, 0, 103440, 0, 103520, 0, 103600, 0, 103680, 0, 103760, 0, 103840, 0, 103920, 0, 104000, 0, 104080, 0, 104160, 0, 104240, 0, 104320, 0, 104400, 0, 104480, 0, 104560, 0, 104640, 0, 104720, 0, 104800, 0, 104880, 0, 104960, 0, 105040, 0, 105120, 0, 105200, 0, 105280, 0, 105360, 0, 105440, 0, 105520, 0, 105600, 0, 105680, 0, 105760, 0, 105840, 0, 105920, 0, 106000, 0, 106080, 0, 106160, 0, 106240, 0, 106320, 0, 106400, 0, 106480, 0, 106560, 0, 106640, 0, 106720, 0, 106800, 0, 106880, 0, 106960, 0, 107040, 0, 107120, 0, 107200, 0, 107280, 0, 107360, 0, 107440, 0, 107520, 0, 107600, 0, 107680, 0, 107760, 0, 107840, 0, 107920, 0, 108000, 0, 108080, 0, 108160, 0, 108240, 0, 108320, 0, 108400, 0, 108480, 0, 108560, 0, 108640, 0, 108720, 0, 108800, 0, 108880, 0, 108960, 0, 109040, 0, 109120, 0, 109200, 0, 109280, 0, 109360, 0, 109440, 0, 109520, 0, 109600, 0, 109680, 0, 109760, 0, 109840, 0, 109920, 0, 110000, 0, 110080, 0, 110160, 0, 110240, 0, 110320, 0, 110400, 0, 110480, 0, 110560, 0, 110640, 0, 110720, 0, 110800, 0, 110880, 0, 110960, 0, 111040, 0, 111120, 0, 111200, 0, 111280, 0, 111360, 0, 111440, 0, 111520, 0, 111600, 0, 111680, 0, 111760, 0, 111840, 0, 111920, 0, 112000, 0, 112080, 0, 112160, 0, 112240, 0, 112320, 0, 112400, 0, 112480, 0, 112560, 0, 112640, 0, 112720, 0, 112800, 0, 112880, 0, 112960, 0, 113040, 0, 113120, 0, 113200, 0, 113280, 0, 113360, 0, 113440, 0, 113520, 0, 113600, 0, 113680, 0, 113760, 0, 113840, 0, 113920, 0, 114000, 0, 114080, 0, 114160, 0, 114240, 0, 114320, 0, 114400, 0, 114480, 0, 114560, 0, 114640, 0, 114720, 0, 114800, 0, 114880, 0, 114960, 0, 115040, 0, 115120, 0, 115200, 0, 115280, 0, 115360, 0, 115440, 0, 115520, 0, 115600, 0, 115680, 0, 115760, 0, 115840, 0, 115920, 0, 116000, 0, 116080, 0, 116160, 0, 116240, 0, 116320, 0, 116400, 0, 116480, 0, 116560, 0, 116640, 0, 116720, 0, 116800, 0, 116880, 0, 116960, 0, 117040, 0, 117120, 0, 117200, 0, 117280, 0, 117360, 0, 117440, 0, 117520, 0, 117600, 0, 117680, 0, 117760, 0, 117840, 0, 117920, 0, 118000, 0, 118080, 0, 118160, 0, 118240, 0, 118320, 0, 118400, 0, 118480, 0, 118560, 0, 118640, 0, 118720, 0, 118800, 0, 118880, 0, 118960, 0, 119040, 0, 119120, 0, 119200, 0, 119280, 0, 119360, 0, 119440, 0, 119520, 0, 119600, 0, 119680, 0, 119760, 0, 119840, 0, 119920, 0, 120000, 0, 120080, 0, 120160, 0, 120240, 0, 120320, 0, 120400, 0, 120480, 0, 120560, 0, 120640, 0, 120720, 0, 120800, 0, 120880, 0, 120960, 0, 121040, 0, 121120, 0, 121200, 0, 121280, 0, 121360, 0, 121440, 0, 121520, 0, 121600, 0, 121680, 0, 121760, 0, 121840, 0, 121920, 0, 122000, 0, 122080, 0, 122160, 0, 122240, 0, 122320, 0, 122400, 0, 122480, 0, 122560, 0, 122640, 0, 122720, 0, 122800, 0, 122880, 0, 122960, 0, 123040, 0, 123120, 0, 123200, 0, 123280, 0, 123360, 0, 123440, 0, 123520, 0, 123600, 0, 123680, 0, 123760, 0, 123840, 0, 123920, 0, 124000, 0, 124080, 0, 124160, 0, 124240, 0, 124320, 0, 124400, 0, 124480, 0, 124560, 0, 124640, 0, 124720, 0, 124800, 0, 124880, 0, 124960, 0, 125040, 0, 125120, 0, 125200, 0, 125280, 0, 125360, 0, 125440, 0, 125520, 0, 125600, 0, 125680, 0, 125760, 0, 125840, 0, 125920, 0, 126000, 0, 126080, 0, 126160, 0, 126240, 0, 126320, 0, 126400, 0, 126480, 0, 126560, 0, 126640, 0, 126720, 0, 126800, 0, 126880, 0, 126960, 0, 127040, 0, 127120, 0, 127200, 0, 127280, 0, 127360, 0, 127440, 0, 127520, 0, 127600, 0, 127680, 0, 127760, 0, 127840, 0, 127920, 0, 128000, 0, 128080, 0, 128160, 0, 128240, 0, 128320, 0, 128400, 0, 128480, 0, 128560, 0, 128640, 0, 128720, 0, 128800, 0, 128880, 0, 128960, 0, 129040, 0, 129120, 0, 129200, 0, 129280, 0, 129360, 0, 129440, 0, 129520, 0, 129600, 0, 129680, 0, 129760, 0, 129840, 0, 129920, 0, 130000, 0, 130080, 0, 130160, 0, 130240, 0, 130320, 0, 130400, 0, 130480, 0, 130560, 0, 130640, 0, 130720, 0, 130800, 0, 130880, 0, 130960, 0, 131040, 0, 131120, 0, 131200, 0, 131280, 0, 131360, 0, 131440, 0, 131520, 0, 131600, 0, 131680, 0, 131760, 0, 131840, 0, 131920, 0, 132000, 0, 132080, 0, 132160, 0, 132240, 0, 132320, 0, 132400, 0, 132480, 0, 132560, 0, 132640, 0, 132720, 0, 132800, 0, 132880, 0, 132960, 0, 133040, 0, 133120, 0, 133200, 0, 133280, 0, 133360, 0, 133440, 0, 133520, 0, 133600, 0, 133680, 0, 133760, 0, 133840, 0, 133920, 0, 134000, 0, 134080, 0, 134160, 0, 134240, 0, 134320, 0, 134400, 0, 134480, 0, 134560, 0, 134640, 0, 134720, 0, 134800, 0, 134880, 0, 134960, 0, 135040, 0, 135120, 0, 135200, 0, 135280, 0, 135360, 0, 135440, 0, 135520, 0, 135600, 0, 135680, 0, 135760, 0, 135840, 0, 135920, 0, 136000, 0, 136080, 0, 136160, 0, 136240, 0, 136320, 0, 136400, 0, 136480, 0, 136560, 0, 136640, 0, 136720, 0, 136800, 0, 136880, 0, 136960, 0, 137040, 0, 137120, 0, 137200, 0, 137280, 0, 137360, 0, 137440, 0, 137520, 0, 137600, 0, 137680, 0, 137760, 0, 137840, 0, 137920, 0, 138000, 0, 138080, 0, 138160, 0, 138240, 0, 138320, 0, 138400, 0, 138480, 0, 138560, 0, 138640, 0, 138720, 0, 138800, 0, 138880, 0, 138960, 0, 139040, 0, 139120, 0, 139200, 0, 139280, 0, 139360, 0, 139440, 0, 139520, 0, 139600, 0, 139680, 0, 139760, 0, 139840, 0, 139920, 0, 140000, 0, 140080, 0, 140160, 0, 140240, 0, 140320, 0, 140400, 0, 140480, 0, 140560, 0, 140640, 0, 140720, 0, 140800, 0, 140880, 0, 140960, 0, 141040, 0, 141120, 0, 141200, 0, 141280, 0, 141360, 0, 141440, 0, 141520, 0, 141600, 0, 141680, 0, 141760, 0, 141840, 0, 141920, 0, 142000, 0, 142080, 0, 142160, 0, 142240, 0, 142320, 0, 142400, 0, 142480, 0, 142560, 0, 142640, 0, 142720, 0, 142800, 0, 142880, 0, 142960, 0, 143040, 0, 143120, 0, 143200, 0, 143280, 0, 143360, 0, 143440, 0, 143520, 0, 143600, 0, 143680, 0, 143760, 0, 143840, 0, 143920, 0, 144000, 0, 144080, 0, 144160, 0, 144240, 0, 144320, 0, 144400, 0, 144480, 0, 144560, 0, 144640, 0, 144720, 0, 144800, 0, 144880, 0, 144960, 0, 145040, 0, 145120, 0, 145200, 0, 145280, 0, 145360, 0, 145440, 0, 145520, 0, 145600, 0, 145680, 0, 145760, 0, 145840, 0, 145920, 0, 146000, 0, 146080, 0, 146160, 0, 146240, 0, 146320, 0, 146400, 0, 146480, 0, 146560, 0, 146640, 0, 146720, 0, 146800, 0, 146880, 0, 146960, 0, 147040, 0, 147120, 0, 147200, 0, 147280, 0, 147360, 0, 147440, 0, 147520, 0, 147600, 0, 147680, 0, 147760, 0, 147840, 0, 147920, 0, 148000, 0, 148080, 0, 148160, 0, 148240, 0, 148320, 0, 148400, 0, 148480, 0, 148560, 0, 148640, 0, 148720, 0, 148800, 0, 148880, 0, 148960, 0, 149040, 0, 149120, 0, 149200, 0, 149280, 0, 149360, 0, 149440, 0, 149520, 0, 149600, 0, 149680, 0, 149760, 0, 149840, 0, 149920, 0, 150000, 0, 150080, 0, 150160, 0, 150240, 0, 150320, 0, 150400, 0, 150480, 0, 150560, 0, 150640, 0, 150720, 0, 150800, 0, 150880, 0, 150960, 0, 151040, 0, 151120, 0, 151200, 0, 151280, 0, 151360, 0, 151440, 0, 151520, 0, 151600, 0, 151680, 0, 151760, 0, 151840, 0, 151920, 0, 152000, 0, 152080, 0, 152160, 0, 152240, 0, 152320, 0, 152400, 0, 152480, 0, 152560, 0, 152640, 0, 152720, 0, 152800, 0, 152880, 0, 152960, 0, 153040, 0, 153120, 0, 153200, 0, 153280, 0, 153360, 0, 153440, 0, 153520, 0, 153600, 0, 153680, 0, 153760, 0, 153840, 0, 153920, 0, 154000, 0, 154080, 0, 154160, 0, 154240, 0, 154320, 0, 154400, 0, 154480, 0, 154560, 0, 154640, 0, 154720, 0, 154800, 0, 154880, 0, 154960, 0, 155040, 0, 155120, 0, 155200, 0, 155280, 0, 155360, 0, 155440, 0, 155520, 0, 155600, 0, 155680, 0, 155760, 0, 155840, 0, 155920, 0, 156000, 0, 156080, 0, 156160, 0, 156240, 0, 156320, 0, 156400, 0, 156480, 0, 156560, 0, 156640, 0, 156720, 0, 156800, 0, 156880, 0, 156960, 0, 157040, 0, 157120, 0, 157200, 0, 157280, 0, 157360, 0, 157440, 0, 157520, 0, 157600, 0, 157680, 0, 157760, 0, 157840, 0, 157920, 0, 158000, 0, 158080, 0, 158160, 0, 158240, 0, 158320, 0, 158400, 0, 158480, 0, 158560, 0, 158640, 0, 158720, 0, 158800, 0, 158880, 0, 158960, 0, 159040, 0, 159120, 0, 159200, 0, 159280, 0, 159360, 0, 159440, 0, 159520, 0, 159600, 0, 159680, 0, 159760, 0, 159840, 0, 159920, 0, 159996, 0, 159996, 960, 0, 960)
lane_thickness = 240.0

[node name="BottomLane" parent="Lanes" index="2" unique_id=204736888]
position = Vector2(0, 730)

[node name="DestructibleGround" parent="Lanes/BottomLane" index="0" unique_id=113000427]
color = Color(1, 1, 1, 1)
polygon = PackedVector2Array(0, 0, 20, 0, 40, 0, 60, 0, 80, 0, 100, 0, 120, 0, 140, 0, 160, 0, 180, 0, 200, 0, 220, 0, 240, 0, 260, 0, 280, 0, 300, 0, 320, 0, 340, 0, 360, 0, 380, 0, 400, 0, 420, 0, 440, 0, 460, 0, 480, 0, 500, 0, 520, 0, 540, 0, 560, 0, 580, 0, 600, 0, 620, 0, 640, 0, 660, 0, 680, 0, 700, 0, 720, 0, 740, 0, 760, 0, 780, 0, 800, 0, 820, 0, 840, 0, 860, 0, 880, 0, 900, 0, 920, 0, 940, 0, 960, 0, 980, 0, 1000, 0, 1020, 0, 1040, 0, 1060, 0, 1080, 0, 1100, 0, 1120, 0, 1140, 0, 1160, 0, 1180, 0, 1200, 0, 1220, 0, 1240, 0, 1260, 0, 1280, 0, 1300, 0, 1320, 0, 1340, 0, 1360, 0, 1380, 0, 1400, 0, 1420, 0, 1440, 0, 1460, 0, 1480, 0, 1500, 0, 1520, 0, 1540, 0, 1560, 0, 1580, 0, 1600, 0, 1620, 0, 1640, 0, 1660, 0, 1680, 0, 1700, 0, 1720, 0, 1740, 0, 1760, 0, 1780, 0, 1800, 0, 1820, 0, 1840, 0, 1860, 0, 1880, 0, 1900, 0, 1920, 0, 1940, 0, 1960, 0, 1980, 0, 2000, 0, 2020, 0, 2040, 0, 2060, 0, 2080, 0, 2100, 0, 2120, 0, 2140, 0, 2160, 0, 2180, 0, 2200, 0, 2220, 0, 2240, 0, 2260, 0, 2280, 0, 2300, 0, 2320, 0, 2340, 0, 2360, 0, 2380, 0, 2400, 0, 2420, 0, 2440, 0, 2460, 0, 2480, 0, 2500, 0, 2520, 0, 2540, 0, 2560, 0, 2580, 0, 2600, 0, 2620, 0, 2640, 0, 2660, 0, 2680, 0, 2700, 0, 2720, 0, 2740, 0, 2760, 0, 2780, 0, 2800, 0, 2820, 0, 2840, 0, 2860, 0, 2880, 0, 2900, 0, 2920, 0, 2940, 0, 2960, 0, 2980, 0, 3000, 0, 3020, 0, 3040, 0, 3060, 0, 3080, 0, 3100, 0, 3120, 0, 3140, 0, 3160, 0, 3180, 0, 3200, 0, 3220, 0, 3240, 0, 3260, 0, 3280, 0, 3300, 0, 3320, 0, 3340, 0, 3360, 0, 3380, 0, 3400, 0, 3420, 0, 3440, 0, 3460, 0, 3480, 0, 3500, 0, 3520, 0, 3540, 0, 3560, 0, 3580, 0, 3600, 0, 3620, 0, 3640, 0, 3660, 0, 3680, 0, 3700, 0, 3720, 0, 3740, 0, 3760, 0, 3780, 0, 3800, 0, 3820, 0, 3840, 0, 3860, 0, 3880, 0, 3900, 0, 3920, 0, 3940, 0, 3960, 0, 3980, 0, 4000, 0, 4020, 0, 4040, 0, 4060, 0, 4080, 0, 4100, 0, 4120, 0, 4140, 0, 4160, 0, 4180, 0, 4200, 0, 4220, 0, 4240, 0, 4260, 0, 4280, 0, 4300, 0, 4320, 0, 4340, 0, 4360, 0, 4380, 0, 4400, 0, 4420, 0, 4440, 0, 4460, 0, 4480, 0, 4500, 0, 4520, 0, 4540, 0, 4560, 0, 4580, 0, 4600, 0, 4620, 0, 4640, 0, 4660, 0, 4680, 0, 4700, 0, 4720, 0, 4740, 0, 4760, 0, 4780, 0, 4800, 0, 4820, 0, 4840, 0, 4860, 0, 4880, 0, 4900, 0, 4920, 0, 4940, 0, 4960, 0, 4980, 0, 5000, 0, 5020, 0, 5040, 0, 5060, 0, 5080, 0, 5100, 0, 5120, 0, 5140, 0, 5160, 0, 5180, 0, 5200, 0, 5220, 0, 5240, 0, 5260, 0, 5280, 0, 5300, 0, 5320, 0, 5340, 0, 5360, 0, 5380, 0, 5400, 0, 5420, 0, 5440, 0, 5460, 0, 5480, 0, 5500, 0, 5520, 0, 5540, 0, 5560, 0, 5580, 0, 5600, 0, 5620, 0, 5640, 0, 5660, 0, 5680, 0, 5700, 0, 5720, 0, 5740, 0, 5760, 0, 5780, 0, 5800, 0, 5820, 0, 5840, 0, 5860, 0, 5880, 0, 5900, 0, 5920, 0, 5940, 0, 5960, 0, 5980, 0, 6000, 0, 6020, 0, 6040, 0, 6060, 0, 6080, 0, 6100, 0, 6120, 0, 6140, 0, 6160, 0, 6180, 0, 6200, 0, 6220, 0, 6240, 0, 6260, 0, 6280, 0, 6300, 0, 6320, 0, 6340, 0, 6360, 0, 6380, 0, 6400, 0, 6420, 0, 6440, 0, 6460, 0, 6480, 0, 6500, 0, 6520, 0, 6540, 0, 6560, 0, 6580, 0, 6600, 0, 6620, 0, 6640, 0, 6660, 0, 6680, 0, 6700, 0, 6720, 0, 6740, 0, 6760, 0, 6780, 0, 6800, 0, 6820, 0, 6840, 0, 6860, 0, 6880, 0, 6900, 0, 6920, 0, 6940, 0, 6960, 0, 6980, 0, 7000, 0, 7020, 0, 7040, 0, 7060, 0, 7080, 0, 7100, 0, 7120, 0, 7140, 0, 7160, 0, 7180, 0, 7200, 0, 7220, 0, 7240, 0, 7260, 0, 7280, 0, 7300, 0, 7320, 0, 7340, 0, 7360, 0, 7380, 0, 7400, 0, 7420, 0, 7440, 0, 7460, 0, 7480, 0, 7500, 0, 7520, 0, 7540, 0, 7560, 0, 7580, 0, 7600, 0, 7620, 0, 7640, 0, 7660, 0, 7680, 0, 7700, 0, 7720, 0, 7740, 0, 7760, 0, 7780, 0, 7800, 0, 7820, 0, 7840, 0, 7860, 0, 7880, 0, 7900, 0, 7920, 0, 7940, 0, 7960, 0, 7980, 0, 8000, 0, 8020, 0, 8040, 0, 8060, 0, 8080, 0, 8100, 0, 8120, 0, 8140, 0, 8160, 0, 8180, 0, 8200, 0, 8220, 0, 8240, 0, 8260, 0, 8280, 0, 8300, 0, 8320, 0, 8340, 0, 8360, 0, 8380, 0, 8400, 0, 8420, 0, 8440, 0, 8460, 0, 8480, 0, 8500, 0, 8520, 0, 8540, 0, 8560, 0, 8580, 0, 8600, 0, 8620, 0, 8640, 0, 8660, 0, 8680, 0, 8700, 0, 8720, 0, 8740, 0, 8760, 0, 8780, 0, 8800, 0, 8820, 0, 8840, 0, 8860, 0, 8880, 0, 8900, 0, 8920, 0, 8940, 0, 8960, 0, 8980, 0, 9000, 0, 9020, 0, 9040, 0, 9060, 0, 9080, 0, 9100, 0, 9120, 0, 9140, 0, 9160, 0, 9180, 0, 9200, 0, 9220, 0, 9240, 0, 9260, 0, 9280, 0, 9300, 0, 9320, 0, 9340, 0, 9360, 0, 9380, 0, 9400, 0, 9420, 0, 9440, 0, 9460, 0, 9480, 0, 9500, 0, 9520, 0, 9540, 0, 9560, 0, 9580, 0, 9600, 0, 9620, 0, 9640, 0, 9660, 0, 9680, 0, 9700, 0, 9720, 0, 9740, 0, 9760, 0, 9780, 0, 9800, 0, 9820, 0, 9840, 0, 9860, 0, 9880, 0, 9900, 0, 9920, 0, 9940, 0, 9960, 0, 9980, 0, 10000, 0, 10020, 0, 10040, 0, 10060, 0, 10080, 0, 10100, 0, 10120, 0, 10140, 0, 10160, 0, 10180, 0, 10200, 0, 10220, 0, 10240, 0, 10260, 0, 10280, 0, 10300, 0, 10320, 0, 10340, 0, 10360, 0, 10380, 0, 10400, 0, 10420, 0, 10440, 0, 10460, 0, 10480, 0, 10500, 0, 10520, 0, 10540, 0, 10560, 0, 10580, 0, 10600, 0, 10620, 0, 10640, 0, 10660, 0, 10680, 0, 10700, 0, 10720, 0, 10740, 0, 10760, 0, 10780, 0, 10800, 0, 10820, 0, 10840, 0, 10860, 0, 10880, 0, 10900, 0, 10920, 0, 10940, 0, 10960, 0, 10980, 0, 11000, 0, 11020, 0, 11040, 0, 11060, 0, 11080, 0, 11100, 0, 11120, 0, 11140, 0, 11160, 0, 11180, 0, 11200, 0, 11220, 0, 11240, 0, 11260, 0, 11280, 0, 11300, 0, 11320, 0, 11340, 0, 11360, 0, 11380, 0, 11400, 0, 11420, 0, 11440, 0, 11460, 0, 11480, 0, 11500, 0, 11520, 0, 11540, 0, 11560, 0, 11580, 0, 11600, 0, 11620, 0, 11640, 0, 11660, 0, 11680, 0, 11700, 0, 11720, 0, 11740, 0, 11760, 0, 11780, 0, 11800, 0, 11820, 0, 11840, 0, 11860, 0, 11880, 0, 11900, 0, 11920, 0, 11940, 0, 11960, 0, 11980, 0, 12000, 0, 12020, 0, 12040, 0, 12060, 0, 12080, 0, 12100, 0, 12120, 0, 12140, 0, 12160, 0, 12180, 0, 12200, 0, 12220, 0, 12240, 0, 12260, 0, 12280, 0, 12300, 0, 12320, 0, 12340, 0, 12360, 0, 12380, 0, 12400, 0, 12420, 0, 12440, 0, 12460, 0, 12480, 0, 12500, 0, 12520, 0, 12540, 0, 12560, 0, 12580, 0, 12600, 0, 12620, 0, 12640, 0, 12660, 0, 12680, 0, 12700, 0, 12720, 0, 12740, 0, 12760, 0, 12780, 0, 12800, 0, 12820, 0, 12840, 0, 12860, 0, 12880, 0, 12900, 0, 12920, 0, 12940, 0, 12960, 0, 12980, 0, 13000, 0, 13020, 0, 13040, 0, 13060, 0, 13080, 0, 13100, 0, 13120, 0, 13140, 0, 13160, 0, 13180, 0, 13200, 0, 13220, 0, 13240, 0, 13260, 0, 13280, 0, 13300, 0, 13320, 0, 13340, 0, 13360, 0, 13380, 0, 13400, 0, 13420, 0, 13440, 0, 13460, 0, 13480, 0, 13500, 0, 13520, 0, 13540, 0, 13560, 0, 13580, 0, 13600, 0, 13620, 0, 13640, 0, 13660, 0, 13680, 0, 13700, 0, 13720, 0, 13740, 0, 13760, 0, 13780, 0, 13800, 0, 13820, 0, 13840, 0, 13860, 0, 13880, 0, 13900, 0, 13920, 0, 13940, 0, 13960, 0, 13980, 0, 14000, 0, 14020, 0, 14040, 0, 14060, 0, 14080, 0, 14100, 0, 14120, 0, 14140, 0, 14160, 0, 14180, 0, 14200, 0, 14220, 0, 14240, 0, 14260, 0, 14280, 0, 14300, 0, 14320, 0, 14340, 0, 14360, 0, 14380, 0, 14400, 0, 14420, 0, 14440, 0, 14460, 0, 14480, 0, 14500, 0, 14520, 0, 14540, 0, 14560, 0, 14580, 0, 14600, 0, 14620, 0, 14640, 0, 14660, 0, 14680, 0, 14700, 0, 14720, 0, 14740, 0, 14760, 0, 14780, 0, 14800, 0, 14820, 0, 14840, 0, 14860, 0, 14880, 0, 14900, 0, 14920, 0, 14940, 0, 14960, 0, 14980, 0, 15000, 0, 15020, 0, 15040, 0, 15060, 0, 15080, 0, 15100, 0, 15120, 0, 15140, 0, 15160, 0, 15180, 0, 15200, 0, 15220, 0, 15240, 0, 15260, 0, 15280, 0, 15300, 0, 15320, 0, 15340, 0, 15360, 0, 15380, 0, 15400, 0, 15420, 0, 15440, 0, 15460, 0, 15480, 0, 15500, 0, 15520, 0, 15540, 0, 15560, 0, 15580, 0, 15600, 0, 15620, 0, 15640, 0, 15660, 0, 15680, 0, 15700, 0, 15720, 0, 15740, 0, 15760, 0, 15780, 0, 15800, 0, 15820, 0, 15840, 0, 15860, 0, 15880, 0, 15900, 0, 15920, 0, 15940, 0, 15960, 0, 15980, 0, 16000, 0, 16020, 0, 16040, 0, 16060, 0, 16080, 0, 16100, 0, 16120, 0, 16140, 0, 16160, 0, 16180, 0, 16200, 0, 16220, 0, 16240, 0, 16260, 0, 16280, 0, 16300, 0, 16320, 0, 16340, 0, 16360, 0, 16380, 0, 16400, 0, 16420, 0, 16440, 0, 16460, 0, 16480, 0, 16500, 0, 16520, 0, 16540, 0, 16560, 0, 16580, 0, 16600, 0, 16620, 0, 16640, 0, 16660, 0, 16680, 0, 16700, 0, 16720, 0, 16740, 0, 16760, 0, 16780, 0, 16800, 0, 16820, 0, 16840, 0, 16860, 0, 16880, 0, 16900, 0, 16920, 0, 16940, 0, 16960, 0, 16980, 0, 17000, 0, 17020, 0, 17040, 0, 17060, 0, 17080, 0, 17100, 0, 17120, 0, 17140, 0, 17160, 0, 17180, 0, 17200, 0, 17220, 0, 17240, 0, 17260, 0, 17280, 0, 17300, 0, 17320, 0, 17340, 0, 17360, 0, 17380, 0, 17400, 0, 17420, 0, 17440, 0, 17460, 0, 17480, 0, 17500, 0, 17520, 0, 17540, 0, 17560, 0, 17580, 0, 17600, 0, 17620, 0, 17640, 0, 17660, 0, 17680, 0, 17700, 0, 17720, 0, 17740, 0, 17760, 0, 17780, 0, 17800, 0, 17820, 0, 17840, 0, 17860, 0, 17880, 0, 17900, 0, 17920, 0, 17940, 0, 17960, 0, 17980, 0, 18000, 0, 18020, 0, 18040, 0, 18060, 0, 18080, 0, 18100, 0, 18120, 0, 18140, 0, 18160, 0, 18180, 0, 18200, 0, 18220, 0, 18240, 0, 18260, 0, 18280, 0, 18300, 0, 18320, 0, 18340, 0, 18360, 0, 18380, 0, 18400, 0, 18420, 0, 18440, 0, 18460, 0, 18480, 0, 18500, 0, 18520, 0, 18540, 0, 18560, 0, 18580, 0, 18600, 0, 18620, 0, 18640, 0, 18660, 0, 18680, 0, 18700, 0, 18720, 0, 18740, 0, 18760, 0, 18780, 0, 18800, 0, 18820, 0, 18840, 0, 18860, 0, 18880, 0, 18900, 0, 18920, 0, 18940, 0, 18960, 0, 18980, 0, 19000, 0, 19020, 0, 19040, 0, 19060, 0, 19080, 0, 19100, 0, 19120, 0, 19140, 0, 19160, 0, 19180, 0, 19200, 0, 19220, 0, 19240, 0, 19260, 0, 19280, 0, 19300, 0, 19320, 0, 19340, 0, 19360, 0, 19380, 0, 19400, 0, 19420, 0, 19440, 0, 19460, 0, 19480, 0, 19500, 0, 19520, 0, 19540, 0, 19560, 0, 19580, 0, 19600, 0, 19620, 0, 19640, 0, 19660, 0, 19680, 0, 19700, 0, 19720, 0, 19740, 0, 19760, 0, 19780, 0, 19800, 0, 19820, 0, 19840, 0, 19860, 0, 19880, 0, 19900, 0, 19920, 0, 19940, 0, 19960, 0, 19980, 0, 20000, 0, 20020, 0, 20040, 0, 20060, 0, 20080, 0, 20100, 0, 20120, 0, 20140, 0, 20160, 0, 20180, 0, 20200, 0, 20220, 0, 20240, 0, 20260, 0, 20280, 0, 20300, 0, 20320, 0, 20340, 0, 20360, 0, 20380, 0, 20400, 0, 20420, 0, 20440, 0, 20460, 0, 20480, 0, 20500, 0, 20520, 0, 20540, 0, 20560, 0, 20580, 0, 20600, 0, 20620, 0, 20640, 0, 20660, 0, 20680, 0, 20700, 0, 20720, 0, 20740, 0, 20760, 0, 20780, 0, 20800, 0, 20820, 0, 20840, 0, 20860, 0, 20880, 0, 20900, 0, 20920, 0, 20940, 0, 20960, 0, 20980, 0, 21000, 0, 21020, 0, 21040, 0, 21060, 0, 21080, 0, 21100, 0, 21120, 0, 21140, 0, 21160, 0, 21180, 0, 21200, 0, 21220, 0, 21240, 0, 21260, 0, 21280, 0, 21300, 0, 21320, 0, 21340, 0, 21360, 0, 21380, 0, 21400, 0, 21420, 0, 21440, 0, 21460, 0, 21480, 0, 21500, 0, 21520, 0, 21540, 0, 21560, 0, 21580, 0, 21600, 0, 21620, 0, 21640, 0, 21660, 0, 21680, 0, 21700, 0, 21720, 0, 21740, 0, 21760, 0, 21780, 0, 21800, 0, 21820, 0, 21840, 0, 21860, 0, 21880, 0, 21900, 0, 21920, 0, 21940, 0, 21960, 0, 21980, 0, 22000, 0, 22020, 0, 22040, 0, 22060, 0, 22080, 0, 22100, 0, 22120, 0, 22140, 0, 22160, 0, 22180, 0, 22200, 0, 22220, 0, 22240, 0, 22260, 0, 22280, 0, 22300, 0, 22320, 0, 22340, 0, 22360, 0, 22380, 0, 22400, 0, 22420, 0, 22440, 0, 22460, 0, 22480, 0, 22500, 0, 22520, 0, 22540, 0, 22560, 0, 22580, 0, 22600, 0, 22620, 0, 22640, 0, 22660, 0, 22680, 0, 22700, 0, 22720, 0, 22740, 0, 22760, 0, 22780, 0, 22800, 0, 22820, 0, 22840, 0, 22860, 0, 22880, 0, 22900, 0, 22920, 0, 22940, 0, 22960, 0, 22980, 0, 23000, 0, 23020, 0, 23040, 0, 23060, 0, 23080, 0, 23100, 0, 23120, 0, 23140, 0, 23160, 0, 23180, 0, 23200, 0, 23220, 0, 23240, 0, 23260, 0, 23280, 0, 23300, 0, 23320, 0, 23340, 0, 23360, 0, 23380, 0, 23400, 0, 23420, 0, 23440, 0, 23460, 0, 23480, 0, 23500, 0, 23520, 0, 23540, 0, 23560, 0, 23580, 0, 23600, 0, 23620, 0, 23640, 0, 23660, 0, 23680, 0, 23700, 0, 23720, 0, 23740, 0, 23760, 0, 23780, 0, 23800, 0, 23820, 0, 23840, 0, 23860, 0, 23880, 0, 23900, 0, 23920, 0, 23940, 0, 23960, 0, 23980, 0, 24000, 0, 24020, 0, 24040, 0, 24060, 0, 24080, 0, 24100, 0, 24120, 0, 24140, 0, 24160, 0, 24180, 0, 24200, 0, 24220, 0, 24240, 0, 24260, 0, 24280, 0, 24300, 0, 24320, 0, 24340, 0, 24360, 0, 24380, 0, 24400, 0, 24420, 0, 24440, 0, 24460, 0, 24480, 0, 24500, 0, 24520, 0, 24540, 0, 24560, 0, 24580, 0, 24600, 0, 24620, 0, 24640, 0, 24660, 0, 24680, 0, 24700, 0, 24720, 0, 24740, 0, 24760, 0, 24780, 0, 24800, 0, 24820, 0, 24840, 0, 24860, 0, 24880, 0, 24900, 0, 24920, 0, 24940, 0, 24960, 0, 24980, 0, 25000, 0, 25020, 0, 25040, 0, 25060, 0, 25080, 0, 25100, 0, 25120, 0, 25140, 0, 25160, 0, 25180, 0, 25200, 0, 25220, 0, 25240, 0, 25260, 0, 25280, 0, 25300, 0, 25320, 0, 25340, 0, 25360, 0, 25380, 0, 25400, 0, 25420, 0, 25440, 0, 25460, 0, 25480, 0, 25500, 0, 25520, 0, 25540, 0, 25560, 0, 25580, 0, 25600, 0, 25620, 0, 25640, 0, 25660, 0, 25680, 0, 25700, 0, 25720, 0, 25740, 0, 25760, 0, 25780, 0, 25800, 0, 25820, 0, 25840, 0, 25860, 0, 25880, 0, 25900, 0, 25920, 0, 25940, 0, 25960, 0, 25980, 0, 26000, 0, 26020, 0, 26040, 0, 26060, 0, 26080, 0, 26100, 0, 26120, 0, 26140, 0, 26160, 0, 26180, 0, 26200, 0, 26220, 0, 26240, 0, 26260, 0, 26280, 0, 26300, 0, 26320, 0, 26340, 0, 26360, 0, 26380, 0, 26400, 0, 26420, 0, 26440, 0, 26460, 0, 26480, 0, 26500, 0, 26520, 0, 26540, 0, 26560, 0, 26580, 0, 26600, 0, 26620, 0, 26640, 0, 26660, 0, 26680, 0, 26700, 0, 26720, 0, 26740, 0, 26760, 0, 26780, 0, 26800, 0, 26820, 0, 26840, 0, 26860, 0, 26880, 0, 26900, 0, 26920, 0, 26940, 0, 26960, 0, 26980, 0, 27000, 0, 27020, 0, 27040, 0, 27060, 0, 27080, 0, 27100, 0, 27120, 0, 27140, 0, 27160, 0, 27180, 0, 27200, 0, 27220, 0, 27240, 0, 27260, 0, 27280, 0, 27300, 0, 27320, 0, 27340, 0, 27360, 0, 27380, 0, 27400, 0, 27420, 0, 27440, 0, 27460, 0, 27480, 0, 27500, 0, 27520, 0, 27540, 0, 27560, 0, 27580, 0, 27600, 0, 27620, 0, 27640, 0, 27660, 0, 27680, 0, 27700, 0, 27720, 0, 27740, 0, 27760, 0, 27780, 0, 27800, 0, 27820, 0, 27840, 0, 27860, 0, 27880, 0, 27900, 0, 27920, 0, 27940, 0, 27960, 0, 27980, 0, 28000, 0, 28020, 0, 28040, 0, 28060, 0, 28080, 0, 28100, 0, 28120, 0, 28140, 0, 28160, 0, 28180, 0, 28200, 0, 28220, 0, 28240, 0, 28260, 0, 28280, 0, 28300, 0, 28320, 0, 28340, 0, 28360, 0, 28380, 0, 28400, 0, 28420, 0, 28440, 0, 28460, 0, 28480, 0, 28500, 0, 28520, 0, 28540, 0, 28560, 0, 28580, 0, 28600, 0, 28620, 0, 28640, 0, 28660, 0, 28680, 0, 28700, 0, 28720, 0, 28740, 0, 28760, 0, 28780, 0, 28800, 0, 28820, 0, 28840, 0, 28860, 0, 28880, 0, 28900, 0, 28920, 0, 28940, 0, 28960, 0, 28980, 0, 29000, 0, 29020, 0, 29040, 0, 29060, 0, 29080, 0, 29100, 0, 29120, 0, 29140, 0, 29160, 0, 29180, 0, 29200, 0, 29220, 0, 29240, 0, 29260, 0, 29280, 0, 29300, 0, 29320, 0, 29340, 0, 29360, 0, 29380, 0, 29400, 0, 29420, 0, 29440, 0, 29460, 0, 29480, 0, 29500, 0, 29520, 0, 29540, 0, 29560, 0, 29580, 0, 29600, 0, 29620, 0, 29640, 0, 29660, 0, 29680, 0, 29700, 0, 29720, 0, 29740, 0, 29760, 0, 29780, 0, 29800, 0, 29820, 0, 29840, 0, 29860, 0, 29880, 0, 29900, 0, 29920, 0, 29940, 0, 29960, 0, 29980, 0, 30000, 0, 30020, 0, 30040, 0, 30060, 0, 30080, 0, 30100, 0, 30120, 0, 30140, 0, 30160, 0, 30180, 0, 30200, 0, 30220, 0, 30240, 0, 30260, 0, 30280, 0, 30300, 0, 30320, 0, 30340, 0, 30360, 0, 30380, 0, 30400, 0, 30420, 0, 30440, 0, 30460, 0, 30480, 0, 30500, 0, 30520, 0, 30540, 0, 30560, 0, 30580, 0, 30600, 0, 30620, 0, 30640, 0, 30660, 0, 30680, 0, 30700, 0, 30720, 0, 30740, 0, 30760, 0, 30780, 0, 30800, 0, 30820, 0, 30840, 0, 30860, 0, 30880, 0, 30900, 0, 30920, 0, 30940, 0, 30960, 0, 30980, 0, 31000, 0, 31020, 0, 31040, 0, 31060, 0, 31080, 0, 31100, 0, 31120, 0, 31140, 0, 31160, 0, 31180, 0, 31200, 0, 31220, 0, 31240, 0, 31260, 0, 31280, 0, 31300, 0, 31320, 0, 31340, 0, 31360, 0, 31380, 0, 31400, 0, 31420, 0, 31440, 0, 31460, 0, 31480, 0, 31500, 0, 31520, 0, 31540, 0, 31560, 0, 31580, 0, 31600, 0, 31620, 0, 31640, 0, 31660, 0, 31680, 0, 31700, 0, 31720, 0, 31740, 0, 31760, 0, 31780, 0, 31800, 0, 31820, 0, 31840, 0, 31860, 0, 31880, 0, 31900, 0, 31920, 0, 31940, 0, 31960, 0, 31980, 0, 32000, 0, 32020, 0, 32040, 0, 32060, 0, 32080, 0, 32100, 0, 32120, 0, 32140, 0, 32160, 0, 32180, 0, 32200, 0, 32220, 0, 32240, 0, 32260, 0, 32280, 0, 32300, 0, 32320, 0, 32340, 0, 32360, 0, 32380, 0, 32400, 0, 32420, 0, 32440, 0, 32460, 0, 32480, 0, 32500, 0, 32520, 0, 32540, 0, 32560, 0, 32580, 0, 32600, 0, 32620, 0, 32640, 0, 32660, 0, 32680, 0, 32700, 0, 32720, 0, 32740, 0, 32760, 0, 32780, 0, 32800, 0, 32820, 0, 32840, 0, 32860, 0, 32880, 0, 32900, 0, 32920, 0, 32940, 0, 32960, 0, 32980, 0, 33000, 0, 33020, 0, 33040, 0, 33060, 0, 33080, 0, 33100, 0, 33120, 0, 33140, 0, 33160, 0, 33180, 0, 33200, 0, 33220, 0, 33240, 0, 33260, 0, 33280, 0, 33300, 0, 33320, 0, 33340, 0, 33360, 0, 33380, 0, 33400, 0, 33420, 0, 33440, 0, 33460, 0, 33480, 0, 33500, 0, 33520, 0, 33540, 0, 33560, 0, 33580, 0, 33600, 0, 33620, 0, 33640, 0, 33660, 0, 33680, 0, 33700, 0, 33720, 0, 33740, 0, 33760, 0, 33780, 0, 33800, 0, 33820, 0, 33840, 0, 33860, 0, 33880, 0, 33900, 0, 33920, 0, 33940, 0, 33960, 0, 33980, 0, 34000, 0, 34020, 0, 34040, 0, 34060, 0, 34080, 0, 34100, 0, 34120, 0, 34140, 0, 34160, 0, 34180, 0, 34200, 0, 34220, 0, 34240, 0, 34260, 0, 34280, 0, 34300, 0, 34320, 0, 34340, 0, 34360, 0, 34380, 0, 34400, 0, 34420, 0, 34440, 0, 34460, 0, 34480, 0, 34500, 0, 34520, 0, 34540, 0, 34560, 0, 34580, 0, 34600, 0, 34620, 0, 34640, 0, 34660, 0, 34680, 0, 34700, 0, 34720, 0, 34740, 0, 34760, 0, 34780, 0, 34800, 0, 34820, 0, 34840, 0, 34860, 0, 34880, 0, 34900, 0, 34920, 0, 34940, 0, 34960, 0, 34980, 0, 35000, 0, 35020, 0, 35040, 0, 35060, 0, 35080, 0, 35100, 0, 35120, 0, 35140, 0, 35160, 0, 35180, 0, 35200, 0, 35220, 0, 35240, 0, 35260, 0, 35280, 0, 35300, 0, 35320, 0, 35340, 0, 35360, 0, 35380, 0, 35400, 0, 35420, 0, 35440, 0, 35460, 0, 35480, 0, 35500, 0, 35520, 0, 35540, 0, 35560, 0, 35580, 0, 35600, 0, 35620, 0, 35640, 0, 35660, 0, 35680, 0, 35700, 0, 35720, 0, 35740, 0, 35760, 0, 35780, 0, 35800, 0, 35820, 0, 35840, 0, 35860, 0, 35880, 0, 35900, 0, 35920, 0, 35940, 0, 35960, 0, 35980, 0, 36000, 0, 36020, 0, 36040, 0, 36060, 0, 36080, 0, 36100, 0, 36120, 0, 36140, 0, 36160, 0, 36180, 0, 36200, 0, 36220, 0, 36240, 0, 36260, 0, 36280, 0, 36300, 0, 36320, 0, 36340, 0, 36360, 0, 36380, 0, 36400, 0, 36420, 0, 36440, 0, 36460, 0, 36480, 0, 36500, 0, 36520, 0, 36540, 0, 36560, 0, 36580, 0, 36600, 0, 36620, 0, 36640, 0, 36660, 0, 36680, 0, 36700, 0, 36720, 0, 36740, 0, 36760, 0, 36780, 0, 36800, 0, 36820, 0, 36840, 0, 36860, 0, 36880, 0, 36900, 0, 36920, 0, 36940, 0, 36960, 0, 36980, 0, 37000, 0, 37020, 0, 37040, 0, 37060, 0, 37080, 0, 37100, 0, 37120, 0, 37140, 0, 37160, 0, 37180, 0, 37200, 0, 37220, 0, 37240, 0, 37260, 0, 37280, 0, 37300, 0, 37320, 0, 37340, 0, 37360, 0, 37380, 0, 37400, 0, 37420, 0, 37440, 0, 37460, 0, 37480, 0, 37500, 0, 37520, 0, 37540, 0, 37560, 0, 37580, 0, 37600, 0, 37620, 0, 37640, 0, 37660, 0, 37680, 0, 37700, 0, 37720, 0, 37740, 0, 37760, 0, 37780, 0, 37800, 0, 37820, 0, 37840, 0, 37860, 0, 37880, 0, 37900, 0, 37920, 0, 37940, 0, 37960, 0, 37980, 0, 38000, 0, 38020, 0, 38040, 0, 38060, 0, 38080, 0, 38100, 0, 38120, 0, 38140, 0, 38160, 0, 38180, 0, 38200, 0, 38220, 0, 38240, 0, 38260, 0, 38280, 0, 38300, 0, 38320, 0, 38340, 0, 38360, 0, 38380, 0, 38400, 0, 38420, 0, 38440, 0, 38460, 0, 38480, 0, 38500, 0, 38520, 0, 38540, 0, 38560, 0, 38580, 0, 38600, 0, 38620, 0, 38640, 0, 38660, 0, 38680, 0, 38700, 0, 38720, 0, 38740, 0, 38760, 0, 38780, 0, 38800, 0, 38820, 0, 38840, 0, 38860, 0, 38880, 0, 38900, 0, 38920, 0, 38940, 0, 38960, 0, 38980, 0, 39000, 0, 39020, 0, 39040, 0, 39060, 0, 39080, 0, 39100, 0, 39120, 0, 39140, 0, 39160, 0, 39180, 0, 39200, 0, 39220, 0, 39240, 0, 39260, 0, 39280, 0, 39300, 0, 39320, 0, 39340, 0, 39360, 0, 39380, 0, 39400, 0, 39420, 0, 39440, 0, 39460, 0, 39480, 0, 39500, 0, 39520, 0, 39540, 0, 39560, 0, 39580, 0, 39600, 0, 39620, 0, 39640, 0, 39660, 0, 39680, 0, 39700, 0, 39720, 0, 39740, 0, 39760, 0, 39780, 0, 39800, 0, 39820, 0, 39840, 0, 39860, 0, 39880, 0, 39900, 0, 39920, 0, 39940, 0, 39960, 0, 39980, 0, 39999, 0, 39999, 250, 0, 250)
uv = PackedVector2Array(0, 0, 80, 0, 160, 0, 240, 0, 320, 0, 400, 0, 480, 0, 560, 0, 640, 0, 720, 0, 800, 0, 880, 0, 960, 0, 1040, 0, 1120, 0, 1200, 0, 1280, 0, 1360, 0, 1440, 0, 1520, 0, 1600, 0, 1680, 0, 1760, 0, 1840, 0, 1920, 0, 2000, 0, 2080, 0, 2160, 0, 2240, 0, 2320, 0, 2400, 0, 2480, 0, 2560, 0, 2640, 0, 2720, 0, 2800, 0, 2880, 0, 2960, 0, 3040, 0, 3120, 0, 3200, 0, 3280, 0, 3360, 0, 3440, 0, 3520, 0, 3600, 0, 3680, 0, 3760, 0, 3840, 0, 3920, 0, 4000, 0, 4080, 0, 4160, 0, 4240, 0, 4320, 0, 4400, 0, 4480, 0, 4560, 0, 4640, 0, 4720, 0, 4800, 0, 4880, 0, 4960, 0, 5040, 0, 5120, 0, 5200, 0, 5280, 0, 5360, 0, 5440, 0, 5520, 0, 5600, 0, 5680, 0, 5760, 0, 5840, 0, 5920, 0, 6000, 0, 6080, 0, 6160, 0, 6240, 0, 6320, 0, 6400, 0, 6480, 0, 6560, 0, 6640, 0, 6720, 0, 6800, 0, 6880, 0, 6960, 0, 7040, 0, 7120, 0, 7200, 0, 7280, 0, 7360, 0, 7440, 0, 7520, 0, 7600, 0, 7680, 0, 7760, 0, 7840, 0, 7920, 0, 8000, 0, 8080, 0, 8160, 0, 8240, 0, 8320, 0, 8400, 0, 8480, 0, 8560, 0, 8640, 0, 8720, 0, 8800, 0, 8880, 0, 8960, 0, 9040, 0, 9120, 0, 9200, 0, 9280, 0, 9360, 0, 9440, 0, 9520, 0, 9600, 0, 9680, 0, 9760, 0, 9840, 0, 9920, 0, 10000, 0, 10080, 0, 10160, 0, 10240, 0, 10320, 0, 10400, 0, 10480, 0, 10560, 0, 10640, 0, 10720, 0, 10800, 0, 10880, 0, 10960, 0, 11040, 0, 11120, 0, 11200, 0, 11280, 0, 11360, 0, 11440, 0, 11520, 0, 11600, 0, 11680, 0, 11760, 0, 11840, 0, 11920, 0, 12000, 0, 12080, 0, 12160, 0, 12240, 0, 12320, 0, 12400, 0, 12480, 0, 12560, 0, 12640, 0, 12720, 0, 12800, 0, 12880, 0, 12960, 0, 13040, 0, 13120, 0, 13200, 0, 13280, 0, 13360, 0, 13440, 0, 13520, 0, 13600, 0, 13680, 0, 13760, 0, 13840, 0, 13920, 0, 14000, 0, 14080, 0, 14160, 0, 14240, 0, 14320, 0, 14400, 0, 14480, 0, 14560, 0, 14640, 0, 14720, 0, 14800, 0, 14880, 0, 14960, 0, 15040, 0, 15120, 0, 15200, 0, 15280, 0, 15360, 0, 15440, 0, 15520, 0, 15600, 0, 15680, 0, 15760, 0, 15840, 0, 15920, 0, 16000, 0, 16080, 0, 16160, 0, 16240, 0, 16320, 0, 16400, 0, 16480, 0, 16560, 0, 16640, 0, 16720, 0, 16800, 0, 16880, 0, 16960, 0, 17040, 0, 17120, 0, 17200, 0, 17280, 0, 17360, 0, 17440, 0, 17520, 0, 17600, 0, 17680, 0, 17760, 0, 17840, 0, 17920, 0, 18000, 0, 18080, 0, 18160, 0, 18240, 0, 18320, 0, 18400, 0, 18480, 0, 18560, 0, 18640, 0, 18720, 0, 18800, 0, 18880, 0, 18960, 0, 19040, 0, 19120, 0, 19200, 0, 19280, 0, 19360, 0, 19440, 0, 19520, 0, 19600, 0, 19680, 0, 19760, 0, 19840, 0, 19920, 0, 20000, 0, 20080, 0, 20160, 0, 20240, 0, 20320, 0, 20400, 0, 20480, 0, 20560, 0, 20640, 0, 20720, 0, 20800, 0, 20880, 0, 20960, 0, 21040, 0, 21120, 0, 21200, 0, 21280, 0, 21360, 0, 21440, 0, 21520, 0, 21600, 0, 21680, 0, 21760, 0, 21840, 0, 21920, 0, 22000, 0, 22080, 0, 22160, 0, 22240, 0, 22320, 0, 22400, 0, 22480, 0, 22560, 0, 22640, 0, 22720, 0, 22800, 0, 22880, 0, 22960, 0, 23040, 0, 23120, 0, 23200, 0, 23280, 0, 23360, 0, 23440, 0, 23520, 0, 23600, 0, 23680, 0, 23760, 0, 23840, 0, 23920, 0, 24000, 0, 24080, 0, 24160, 0, 24240, 0, 24320, 0, 24400, 0, 24480, 0, 24560, 0, 24640, 0, 24720, 0, 24800, 0, 24880, 0, 24960, 0, 25040, 0, 25120, 0, 25200, 0, 25280, 0, 25360, 0, 25440, 0, 25520, 0, 25600, 0, 25680, 0, 25760, 0, 25840, 0, 25920, 0, 26000, 0, 26080, 0, 26160, 0, 26240, 0, 26320, 0, 26400, 0, 26480, 0, 26560, 0, 26640, 0, 26720, 0, 26800, 0, 26880, 0, 26960, 0, 27040, 0, 27120, 0, 27200, 0, 27280, 0, 27360, 0, 27440, 0, 27520, 0, 27600, 0, 27680, 0, 27760, 0, 27840, 0, 27920, 0, 28000, 0, 28080, 0, 28160, 0, 28240, 0, 28320, 0, 28400, 0, 28480, 0, 28560, 0, 28640, 0, 28720, 0, 28800, 0, 28880, 0, 28960, 0, 29040, 0, 29120, 0, 29200, 0, 29280, 0, 29360, 0, 29440, 0, 29520, 0, 29600, 0, 29680, 0, 29760, 0, 29840, 0, 29920, 0, 30000, 0, 30080, 0, 30160, 0, 30240, 0, 30320, 0, 30400, 0, 30480, 0, 30560, 0, 30640, 0, 30720, 0, 30800, 0, 30880, 0, 30960, 0, 31040, 0, 31120, 0, 31200, 0, 31280, 0, 31360, 0, 31440, 0, 31520, 0, 31600, 0, 31680, 0, 31760, 0, 31840, 0, 31920, 0, 32000, 0, 32080, 0, 32160, 0, 32240, 0, 32320, 0, 32400, 0, 32480, 0, 32560, 0, 32640, 0, 32720, 0, 32800, 0, 32880, 0, 32960, 0, 33040, 0, 33120, 0, 33200, 0, 33280, 0, 33360, 0, 33440, 0, 33520, 0, 33600, 0, 33680, 0, 33760, 0, 33840, 0, 33920, 0, 34000, 0, 34080, 0, 34160, 0, 34240, 0, 34320, 0, 34400, 0, 34480, 0, 34560, 0, 34640, 0, 34720, 0, 34800, 0, 34880, 0, 34960, 0, 35040, 0, 35120, 0, 35200, 0, 35280, 0, 35360, 0, 35440, 0, 35520, 0, 35600, 0, 35680, 0, 35760, 0, 35840, 0, 35920, 0, 36000, 0, 36080, 0, 36160, 0, 36240, 0, 36320, 0, 36400, 0, 36480, 0, 36560, 0, 36640, 0, 36720, 0, 36800, 0, 36880, 0, 36960, 0, 37040, 0, 37120, 0, 37200, 0, 37280, 0, 37360, 0, 37440, 0, 37520, 0, 37600, 0, 37680, 0, 37760, 0, 37840, 0, 37920, 0, 38000, 0, 38080, 0, 38160, 0, 38240, 0, 38320, 0, 38400, 0, 38480, 0, 38560, 0, 38640, 0, 38720, 0, 38800, 0, 38880, 0, 38960, 0, 39040, 0, 39120, 0, 39200, 0, 39280, 0, 39360, 0, 39440, 0, 39520, 0, 39600, 0, 39680, 0, 39760, 0, 39840, 0, 39920, 0, 40000, 0, 40080, 0, 40160, 0, 40240, 0, 40320, 0, 40400, 0, 40480, 0, 40560, 0, 40640, 0, 40720, 0, 40800, 0, 40880, 0, 40960, 0, 41040, 0, 41120, 0, 41200, 0, 41280, 0, 41360, 0, 41440, 0, 41520, 0, 41600, 0, 41680, 0, 41760, 0, 41840, 0, 41920, 0, 42000, 0, 42080, 0, 42160, 0, 42240, 0, 42320, 0, 42400, 0, 42480, 0, 42560, 0, 42640, 0, 42720, 0, 42800, 0, 42880, 0, 42960, 0, 43040, 0, 43120, 0, 43200, 0, 43280, 0, 43360, 0, 43440, 0, 43520, 0, 43600, 0, 43680, 0, 43760, 0, 43840, 0, 43920, 0, 44000, 0, 44080, 0, 44160, 0, 44240, 0, 44320, 0, 44400, 0, 44480, 0, 44560, 0, 44640, 0, 44720, 0, 44800, 0, 44880, 0, 44960, 0, 45040, 0, 45120, 0, 45200, 0, 45280, 0, 45360, 0, 45440, 0, 45520, 0, 45600, 0, 45680, 0, 45760, 0, 45840, 0, 45920, 0, 46000, 0, 46080, 0, 46160, 0, 46240, 0, 46320, 0, 46400, 0, 46480, 0, 46560, 0, 46640, 0, 46720, 0, 46800, 0, 46880, 0, 46960, 0, 47040, 0, 47120, 0, 47200, 0, 47280, 0, 47360, 0, 47440, 0, 47520, 0, 47600, 0, 47680, 0, 47760, 0, 47840, 0, 47920, 0, 48000, 0, 48080, 0, 48160, 0, 48240, 0, 48320, 0, 48400, 0, 48480, 0, 48560, 0, 48640, 0, 48720, 0, 48800, 0, 48880, 0, 48960, 0, 49040, 0, 49120, 0, 49200, 0, 49280, 0, 49360, 0, 49440, 0, 49520, 0, 49600, 0, 49680, 0, 49760, 0, 49840, 0, 49920, 0, 50000, 0, 50080, 0, 50160, 0, 50240, 0, 50320, 0, 50400, 0, 50480, 0, 50560, 0, 50640, 0, 50720, 0, 50800, 0, 50880, 0, 50960, 0, 51040, 0, 51120, 0, 51200, 0, 51280, 0, 51360, 0, 51440, 0, 51520, 0, 51600, 0, 51680, 0, 51760, 0, 51840, 0, 51920, 0, 52000, 0, 52080, 0, 52160, 0, 52240, 0, 52320, 0, 52400, 0, 52480, 0, 52560, 0, 52640, 0, 52720, 0, 52800, 0, 52880, 0, 52960, 0, 53040, 0, 53120, 0, 53200, 0, 53280, 0, 53360, 0, 53440, 0, 53520, 0, 53600, 0, 53680, 0, 53760, 0, 53840, 0, 53920, 0, 54000, 0, 54080, 0, 54160, 0, 54240, 0, 54320, 0, 54400, 0, 54480, 0, 54560, 0, 54640, 0, 54720, 0, 54800, 0, 54880, 0, 54960, 0, 55040, 0, 55120, 0, 55200, 0, 55280, 0, 55360, 0, 55440, 0, 55520, 0, 55600, 0, 55680, 0, 55760, 0, 55840, 0, 55920, 0, 56000, 0, 56080, 0, 56160, 0, 56240, 0, 56320, 0, 56400, 0, 56480, 0, 56560, 0, 56640, 0, 56720, 0, 56800, 0, 56880, 0, 56960, 0, 57040, 0, 57120, 0, 57200, 0, 57280, 0, 57360, 0, 57440, 0, 57520, 0, 57600, 0, 57680, 0, 57760, 0, 57840, 0, 57920, 0, 58000, 0, 58080, 0, 58160, 0, 58240, 0, 58320, 0, 58400, 0, 58480, 0, 58560, 0, 58640, 0, 58720, 0, 58800, 0, 58880, 0, 58960, 0, 59040, 0, 59120, 0, 59200, 0, 59280, 0, 59360, 0, 59440, 0, 59520, 0, 59600, 0, 59680, 0, 59760, 0, 59840, 0, 59920, 0, 60000, 0, 60080, 0, 60160, 0, 60240, 0, 60320, 0, 60400, 0, 60480, 0, 60560, 0, 60640, 0, 60720, 0, 60800, 0, 60880, 0, 60960, 0, 61040, 0, 61120, 0, 61200, 0, 61280, 0, 61360, 0, 61440, 0, 61520, 0, 61600, 0, 61680, 0, 61760, 0, 61840, 0, 61920, 0, 62000, 0, 62080, 0, 62160, 0, 62240, 0, 62320, 0, 62400, 0, 62480, 0, 62560, 0, 62640, 0, 62720, 0, 62800, 0, 62880, 0, 62960, 0, 63040, 0, 63120, 0, 63200, 0, 63280, 0, 63360, 0, 63440, 0, 63520, 0, 63600, 0, 63680, 0, 63760, 0, 63840, 0, 63920, 0, 64000, 0, 64080, 0, 64160, 0, 64240, 0, 64320, 0, 64400, 0, 64480, 0, 64560, 0, 64640, 0, 64720, 0, 64800, 0, 64880, 0, 64960, 0, 65040, 0, 65120, 0, 65200, 0, 65280, 0, 65360, 0, 65440, 0, 65520, 0, 65600, 0, 65680, 0, 65760, 0, 65840, 0, 65920, 0, 66000, 0, 66080, 0, 66160, 0, 66240, 0, 66320, 0, 66400, 0, 66480, 0, 66560, 0, 66640, 0, 66720, 0, 66800, 0, 66880, 0, 66960, 0, 67040, 0, 67120, 0, 67200, 0, 67280, 0, 67360, 0, 67440, 0, 67520, 0, 67600, 0, 67680, 0, 67760, 0, 67840, 0, 67920, 0, 68000, 0, 68080, 0, 68160, 0, 68240, 0, 68320, 0, 68400, 0, 68480, 0, 68560, 0, 68640, 0, 68720, 0, 68800, 0, 68880, 0, 68960, 0, 69040, 0, 69120, 0, 69200, 0, 69280, 0, 69360, 0, 69440, 0, 69520, 0, 69600, 0, 69680, 0, 69760, 0, 69840, 0, 69920, 0, 70000, 0, 70080, 0, 70160, 0, 70240, 0, 70320, 0, 70400, 0, 70480, 0, 70560, 0, 70640, 0, 70720, 0, 70800, 0, 70880, 0, 70960, 0, 71040, 0, 71120, 0, 71200, 0, 71280, 0, 71360, 0, 71440, 0, 71520, 0, 71600, 0, 71680, 0, 71760, 0, 71840, 0, 71920, 0, 72000, 0, 72080, 0, 72160, 0, 72240, 0, 72320, 0, 72400, 0, 72480, 0, 72560, 0, 72640, 0, 72720, 0, 72800, 0, 72880, 0, 72960, 0, 73040, 0, 73120, 0, 73200, 0, 73280, 0, 73360, 0, 73440, 0, 73520, 0, 73600, 0, 73680, 0, 73760, 0, 73840, 0, 73920, 0, 74000, 0, 74080, 0, 74160, 0, 74240, 0, 74320, 0, 74400, 0, 74480, 0, 74560, 0, 74640, 0, 74720, 0, 74800, 0, 74880, 0, 74960, 0, 75040, 0, 75120, 0, 75200, 0, 75280, 0, 75360, 0, 75440, 0, 75520, 0, 75600, 0, 75680, 0, 75760, 0, 75840, 0, 75920, 0, 76000, 0, 76080, 0, 76160, 0, 76240, 0, 76320, 0, 76400, 0, 76480, 0, 76560, 0, 76640, 0, 76720, 0, 76800, 0, 76880, 0, 76960, 0, 77040, 0, 77120, 0, 77200, 0, 77280, 0, 77360, 0, 77440, 0, 77520, 0, 77600, 0, 77680, 0, 77760, 0, 77840, 0, 77920, 0, 78000, 0, 78080, 0, 78160, 0, 78240, 0, 78320, 0, 78400, 0, 78480, 0, 78560, 0, 78640, 0, 78720, 0, 78800, 0, 78880, 0, 78960, 0, 79040, 0, 79120, 0, 79200, 0, 79280, 0, 79360, 0, 79440, 0, 79520, 0, 79600, 0, 79680, 0, 79760, 0, 79840, 0, 79920, 0, 80000, 0, 80080, 0, 80160, 0, 80240, 0, 80320, 0, 80400, 0, 80480, 0, 80560, 0, 80640, 0, 80720, 0, 80800, 0, 80880, 0, 80960, 0, 81040, 0, 81120, 0, 81200, 0, 81280, 0, 81360, 0, 81440, 0, 81520, 0, 81600, 0, 81680, 0, 81760, 0, 81840, 0, 81920, 0, 82000, 0, 82080, 0, 82160, 0, 82240, 0, 82320, 0, 82400, 0, 82480, 0, 82560, 0, 82640, 0, 82720, 0, 82800, 0, 82880, 0, 82960, 0, 83040, 0, 83120, 0, 83200, 0, 83280, 0, 83360, 0, 83440, 0, 83520, 0, 83600, 0, 83680, 0, 83760, 0, 83840, 0, 83920, 0, 84000, 0, 84080, 0, 84160, 0, 84240, 0, 84320, 0, 84400, 0, 84480, 0, 84560, 0, 84640, 0, 84720, 0, 84800, 0, 84880, 0, 84960, 0, 85040, 0, 85120, 0, 85200, 0, 85280, 0, 85360, 0, 85440, 0, 85520, 0, 85600, 0, 85680, 0, 85760, 0, 85840, 0, 85920, 0, 86000, 0, 86080, 0, 86160, 0, 86240, 0, 86320, 0, 86400, 0, 86480, 0, 86560, 0, 86640, 0, 86720, 0, 86800, 0, 86880, 0, 86960, 0, 87040, 0, 87120, 0, 87200, 0, 87280, 0, 87360, 0, 87440, 0, 87520, 0, 87600, 0, 87680, 0, 87760, 0, 87840, 0, 87920, 0, 88000, 0, 88080, 0, 88160, 0, 88240, 0, 88320, 0, 88400, 0, 88480, 0, 88560, 0, 88640, 0, 88720, 0, 88800, 0, 88880, 0, 88960, 0, 89040, 0, 89120, 0, 89200, 0, 89280, 0, 89360, 0, 89440, 0, 89520, 0, 89600, 0, 89680, 0, 89760, 0, 89840, 0, 89920, 0, 90000, 0, 90080, 0, 90160, 0, 90240, 0, 90320, 0, 90400, 0, 90480, 0, 90560, 0, 90640, 0, 90720, 0, 90800, 0, 90880, 0, 90960, 0, 91040, 0, 91120, 0, 91200, 0, 91280, 0, 91360, 0, 91440, 0, 91520, 0, 91600, 0, 91680, 0, 91760, 0, 91840, 0, 91920, 0, 92000, 0, 92080, 0, 92160, 0, 92240, 0, 92320, 0, 92400, 0, 92480, 0, 92560, 0, 92640, 0, 92720, 0, 92800, 0, 92880, 0, 92960, 0, 93040, 0, 93120, 0, 93200, 0, 93280, 0, 93360, 0, 93440, 0, 93520, 0, 93600, 0, 93680, 0, 93760, 0, 93840, 0, 93920, 0, 94000, 0, 94080, 0, 94160, 0, 94240, 0, 94320, 0, 94400, 0, 94480, 0, 94560, 0, 94640, 0, 94720, 0, 94800, 0, 94880, 0, 94960, 0, 95040, 0, 95120, 0, 95200, 0, 95280, 0, 95360, 0, 95440, 0, 95520, 0, 95600, 0, 95680, 0, 95760, 0, 95840, 0, 95920, 0, 96000, 0, 96080, 0, 96160, 0, 96240, 0, 96320, 0, 96400, 0, 96480, 0, 96560, 0, 96640, 0, 96720, 0, 96800, 0, 96880, 0, 96960, 0, 97040, 0, 97120, 0, 97200, 0, 97280, 0, 97360, 0, 97440, 0, 97520, 0, 97600, 0, 97680, 0, 97760, 0, 97840, 0, 97920, 0, 98000, 0, 98080, 0, 98160, 0, 98240, 0, 98320, 0, 98400, 0, 98480, 0, 98560, 0, 98640, 0, 98720, 0, 98800, 0, 98880, 0, 98960, 0, 99040, 0, 99120, 0, 99200, 0, 99280, 0, 99360, 0, 99440, 0, 99520, 0, 99600, 0, 99680, 0, 99760, 0, 99840, 0, 99920, 0, 100000, 0, 100080, 0, 100160, 0, 100240, 0, 100320, 0, 100400, 0, 100480, 0, 100560, 0, 100640, 0, 100720, 0, 100800, 0, 100880, 0, 100960, 0, 101040, 0, 101120, 0, 101200, 0, 101280, 0, 101360, 0, 101440, 0, 101520, 0, 101600, 0, 101680, 0, 101760, 0, 101840, 0, 101920, 0, 102000, 0, 102080, 0, 102160, 0, 102240, 0, 102320, 0, 102400, 0, 102480, 0, 102560, 0, 102640, 0, 102720, 0, 102800, 0, 102880, 0, 102960, 0, 103040, 0, 103120, 0, 103200, 0, 103280, 0, 103360, 0, 103440, 0, 103520, 0, 103600, 0, 103680, 0, 103760, 0, 103840, 0, 103920, 0, 104000, 0, 104080, 0, 104160, 0, 104240, 0, 104320, 0, 104400, 0, 104480, 0, 104560, 0, 104640, 0, 104720, 0, 104800, 0, 104880, 0, 104960, 0, 105040, 0, 105120, 0, 105200, 0, 105280, 0, 105360, 0, 105440, 0, 105520, 0, 105600, 0, 105680, 0, 105760, 0, 105840, 0, 105920, 0, 106000, 0, 106080, 0, 106160, 0, 106240, 0, 106320, 0, 106400, 0, 106480, 0, 106560, 0, 106640, 0, 106720, 0, 106800, 0, 106880, 0, 106960, 0, 107040, 0, 107120, 0, 107200, 0, 107280, 0, 107360, 0, 107440, 0, 107520, 0, 107600, 0, 107680, 0, 107760, 0, 107840, 0, 107920, 0, 108000, 0, 108080, 0, 108160, 0, 108240, 0, 108320, 0, 108400, 0, 108480, 0, 108560, 0, 108640, 0, 108720, 0, 108800, 0, 108880, 0, 108960, 0, 109040, 0, 109120, 0, 109200, 0, 109280, 0, 109360, 0, 109440, 0, 109520, 0, 109600, 0, 109680, 0, 109760, 0, 109840, 0, 109920, 0, 110000, 0, 110080, 0, 110160, 0, 110240, 0, 110320, 0, 110400, 0, 110480, 0, 110560, 0, 110640, 0, 110720, 0, 110800, 0, 110880, 0, 110960, 0, 111040, 0, 111120, 0, 111200, 0, 111280, 0, 111360, 0, 111440, 0, 111520, 0, 111600, 0, 111680, 0, 111760, 0, 111840, 0, 111920, 0, 112000, 0, 112080, 0, 112160, 0, 112240, 0, 112320, 0, 112400, 0, 112480, 0, 112560, 0, 112640, 0, 112720, 0, 112800, 0, 112880, 0, 112960, 0, 113040, 0, 113120, 0, 113200, 0, 113280, 0, 113360, 0, 113440, 0, 113520, 0, 113600, 0, 113680, 0, 113760, 0, 113840, 0, 113920, 0, 114000, 0, 114080, 0, 114160, 0, 114240, 0, 114320, 0, 114400, 0, 114480, 0, 114560, 0, 114640, 0, 114720, 0, 114800, 0, 114880, 0, 114960, 0, 115040, 0, 115120, 0, 115200, 0, 115280, 0, 115360, 0, 115440, 0, 115520, 0, 115600, 0, 115680, 0, 115760, 0, 115840, 0, 115920, 0, 116000, 0, 116080, 0, 116160, 0, 116240, 0, 116320, 0, 116400, 0, 116480, 0, 116560, 0, 116640, 0, 116720, 0, 116800, 0, 116880, 0, 116960, 0, 117040, 0, 117120, 0, 117200, 0, 117280, 0, 117360, 0, 117440, 0, 117520, 0, 117600, 0, 117680, 0, 117760, 0, 117840, 0, 117920, 0, 118000, 0, 118080, 0, 118160, 0, 118240, 0, 118320, 0, 118400, 0, 118480, 0, 118560, 0, 118640, 0, 118720, 0, 118800, 0, 118880, 0, 118960, 0, 119040, 0, 119120, 0, 119200, 0, 119280, 0, 119360, 0, 119440, 0, 119520, 0, 119600, 0, 119680, 0, 119760, 0, 119840, 0, 119920, 0, 120000, 0, 120080, 0, 120160, 0, 120240, 0, 120320, 0, 120400, 0, 120480, 0, 120560, 0, 120640, 0, 120720, 0, 120800, 0, 120880, 0, 120960, 0, 121040, 0, 121120, 0, 121200, 0, 121280, 0, 121360, 0, 121440, 0, 121520, 0, 121600, 0, 121680, 0, 121760, 0, 121840, 0, 121920, 0, 122000, 0, 122080, 0, 122160, 0, 122240, 0, 122320, 0, 122400, 0, 122480, 0, 122560, 0, 122640, 0, 122720, 0, 122800, 0, 122880, 0, 122960, 0, 123040, 0, 123120, 0, 123200, 0, 123280, 0, 123360, 0, 123440, 0, 123520, 0, 123600, 0, 123680, 0, 123760, 0, 123840, 0, 123920, 0, 124000, 0, 124080, 0, 124160, 0, 124240, 0, 124320, 0, 124400, 0, 124480, 0, 124560, 0, 124640, 0, 124720, 0, 124800, 0, 124880, 0, 124960, 0, 125040, 0, 125120, 0, 125200, 0, 125280, 0, 125360, 0, 125440, 0, 125520, 0, 125600, 0, 125680, 0, 125760, 0, 125840, 0, 125920, 0, 126000, 0, 126080, 0, 126160, 0, 126240, 0, 126320, 0, 126400, 0, 126480, 0, 126560, 0, 126640, 0, 126720, 0, 126800, 0, 126880, 0, 126960, 0, 127040, 0, 127120, 0, 127200, 0, 127280, 0, 127360, 0, 127440, 0, 127520, 0, 127600, 0, 127680, 0, 127760, 0, 127840, 0, 127920, 0, 128000, 0, 128080, 0, 128160, 0, 128240, 0, 128320, 0, 128400, 0, 128480, 0, 128560, 0, 128640, 0, 128720, 0, 128800, 0, 128880, 0, 128960, 0, 129040, 0, 129120, 0, 129200, 0, 129280, 0, 129360, 0, 129440, 0, 129520, 0, 129600, 0, 129680, 0, 129760, 0, 129840, 0, 129920, 0, 130000, 0, 130080, 0, 130160, 0, 130240, 0, 130320, 0, 130400, 0, 130480, 0, 130560, 0, 130640, 0, 130720, 0, 130800, 0, 130880, 0, 130960, 0, 131040, 0, 131120, 0, 131200, 0, 131280, 0, 131360, 0, 131440, 0, 131520, 0, 131600, 0, 131680, 0, 131760, 0, 131840, 0, 131920, 0, 132000, 0, 132080, 0, 132160, 0, 132240, 0, 132320, 0, 132400, 0, 132480, 0, 132560, 0, 132640, 0, 132720, 0, 132800, 0, 132880, 0, 132960, 0, 133040, 0, 133120, 0, 133200, 0, 133280, 0, 133360, 0, 133440, 0, 133520, 0, 133600, 0, 133680, 0, 133760, 0, 133840, 0, 133920, 0, 134000, 0, 134080, 0, 134160, 0, 134240, 0, 134320, 0, 134400, 0, 134480, 0, 134560, 0, 134640, 0, 134720, 0, 134800, 0, 134880, 0, 134960, 0, 135040, 0, 135120, 0, 135200, 0, 135280, 0, 135360, 0, 135440, 0, 135520, 0, 135600, 0, 135680, 0, 135760, 0, 135840, 0, 135920, 0, 136000, 0, 136080, 0, 136160, 0, 136240, 0, 136320, 0, 136400, 0, 136480, 0, 136560, 0, 136640, 0, 136720, 0, 136800, 0, 136880, 0, 136960, 0, 137040, 0, 137120, 0, 137200, 0, 137280, 0, 137360, 0, 137440, 0, 137520, 0, 137600, 0, 137680, 0, 137760, 0, 137840, 0, 137920, 0, 138000, 0, 138080, 0, 138160, 0, 138240, 0, 138320, 0, 138400, 0, 138480, 0, 138560, 0, 138640, 0, 138720, 0, 138800, 0, 138880, 0, 138960, 0, 139040, 0, 139120, 0, 139200, 0, 139280, 0, 139360, 0, 139440, 0, 139520, 0, 139600, 0, 139680, 0, 139760, 0, 139840, 0, 139920, 0, 140000, 0, 140080, 0, 140160, 0, 140240, 0, 140320, 0, 140400, 0, 140480, 0, 140560, 0, 140640, 0, 140720, 0, 140800, 0, 140880, 0, 140960, 0, 141040, 0, 141120, 0, 141200, 0, 141280, 0, 141360, 0, 141440, 0, 141520, 0, 141600, 0, 141680, 0, 141760, 0, 141840, 0, 141920, 0, 142000, 0, 142080, 0, 142160, 0, 142240, 0, 142320, 0, 142400, 0, 142480, 0, 142560, 0, 142640, 0, 142720, 0, 142800, 0, 142880, 0, 142960, 0, 143040, 0, 143120, 0, 143200, 0, 143280, 0, 143360, 0, 143440, 0, 143520, 0, 143600, 0, 143680, 0, 143760, 0, 143840, 0, 143920, 0, 144000, 0, 144080, 0, 144160, 0, 144240, 0, 144320, 0, 144400, 0, 144480, 0, 144560, 0, 144640, 0, 144720, 0, 144800, 0, 144880, 0, 144960, 0, 145040, 0, 145120, 0, 145200, 0, 145280, 0, 145360, 0, 145440, 0, 145520, 0, 145600, 0, 145680, 0, 145760, 0, 145840, 0, 145920, 0, 146000, 0, 146080, 0, 146160, 0, 146240, 0, 146320, 0, 146400, 0, 146480, 0, 146560, 0, 146640, 0, 146720, 0, 146800, 0, 146880, 0, 146960, 0, 147040, 0, 147120, 0, 147200, 0, 147280, 0, 147360, 0, 147440, 0, 147520, 0, 147600, 0, 147680, 0, 147760, 0, 147840, 0, 147920, 0, 148000, 0, 148080, 0, 148160, 0, 148240, 0, 148320, 0, 148400, 0, 148480, 0, 148560, 0, 148640, 0, 148720, 0, 148800, 0, 148880, 0, 148960, 0, 149040, 0, 149120, 0, 149200, 0, 149280, 0, 149360, 0, 149440, 0, 149520, 0, 149600, 0, 149680, 0, 149760, 0, 149840, 0, 149920, 0, 150000, 0, 150080, 0, 150160, 0, 150240, 0, 150320, 0, 150400, 0, 150480, 0, 150560, 0, 150640, 0, 150720, 0, 150800, 0, 150880, 0, 150960, 0, 151040, 0, 151120, 0, 151200, 0, 151280, 0, 151360, 0, 151440, 0, 151520, 0, 151600, 0, 151680, 0, 151760, 0, 151840, 0, 151920, 0, 152000, 0, 152080, 0, 152160, 0, 152240, 0, 152320, 0, 152400, 0, 152480, 0, 152560, 0, 152640, 0, 152720, 0, 152800, 0, 152880, 0, 152960, 0, 153040, 0, 153120, 0, 153200, 0, 153280, 0, 153360, 0, 153440, 0, 153520, 0, 153600, 0, 153680, 0, 153760, 0, 153840, 0, 153920, 0, 154000, 0, 154080, 0, 154160, 0, 154240, 0, 154320, 0, 154400, 0, 154480, 0, 154560, 0, 154640, 0, 154720, 0, 154800, 0, 154880, 0, 154960, 0, 155040, 0, 155120, 0, 155200, 0, 155280, 0, 155360, 0, 155440, 0, 155520, 0, 155600, 0, 155680, 0, 155760, 0, 155840, 0, 155920, 0, 156000, 0, 156080, 0, 156160, 0, 156240, 0, 156320, 0, 156400, 0, 156480, 0, 156560, 0, 156640, 0, 156720, 0, 156800, 0, 156880, 0, 156960, 0, 157040, 0, 157120, 0, 157200, 0, 157280, 0, 157360, 0, 157440, 0, 157520, 0, 157600, 0, 157680, 0, 157760, 0, 157840, 0, 157920, 0, 158000, 0, 158080, 0, 158160, 0, 158240, 0, 158320, 0, 158400, 0, 158480, 0, 158560, 0, 158640, 0, 158720, 0, 158800, 0, 158880, 0, 158960, 0, 159040, 0, 159120, 0, 159200, 0, 159280, 0, 159360, 0, 159440, 0, 159520, 0, 159600, 0, 159680, 0, 159760, 0, 159840, 0, 159920, 0, 159996, 0, 159996, 1000, 0, 1000)

[node name="british_factory" parent="." unique_id=462115179 instance=ExtResource("6_k53ln")]
z_index = -1
position = Vector2(436, 387.00003)
scale = Vector2(0.9, 0.9)
script = null

[node name="PlaneMarker" parent="british_factory" index="0" unique_id=2012376125]
position = Vector2(558.8889, -23.33334)

[node name="TankMarker" parent="british_factory" index="1" unique_id=723914088]
position = Vector2(203.33336, 391.1111)

[node name="british_barracks" parent="." unique_id=2036913953 instance=ExtResource("7_uwhxi")]
z_index = -1
position = Vector2(1155.0001, 593)
scale = Vector2(0.4, 0.4)

[node name="InfantryMarker" parent="british_barracks" index="0" unique_id=1781454727]
position = Vector2(-4.4444427, 382.22217)

[node name="german_factory" parent="." unique_id=613772518 instance=ExtResource("8_xr3kp")]
z_index = -1
position = Vector2(11981.999, 360)
scale = Vector2(0.55, 0.55)
flip_h = true
script = null

[node name="german_barracks" parent="." unique_id=622011566 instance=ExtResource("9_y3su5")]
z_index = -1
position = Vector2(12389, 792)
scale = Vector2(0.25, 0.25)
flip_h = true

[editable path="sky_day"]
[editable path="Lanes"]
[editable path="british_factory"]
[editable path="british_barracks"]
[editable path="german_factory"]
[editable path="german_barracks"]
```
