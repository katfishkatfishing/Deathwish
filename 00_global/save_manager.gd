extends Node

const SLOTS: Array[String] = ["save_01", "save_02", "save_03"]

var current_slot: int = 0
var save_data: Dictionary = {}
var discovered_areas: Array = []
var persistent_data: Dictionary = {}

var new_game_scene: String = "res://levels/00_dungeon/level_dungeon.tscn"

func _ready() -> void:
	SceneManager.scene_entered.connect(on_scene_entered)

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		#quick save/quick load hotkeys
		if event.keycode == KEY_F5:
			save_game()
		elif event.keycode == KEY_F7:
			load_game()
		elif event.keycode == KEY_1:
			current_slot = 0
		elif event.keycode == KEY_2:
			current_slot = 1
		elif event.keycode == KEY_3:
			current_slot = 2

func get_file_name(slot: int = current_slot) -> String:
	return "user://" + SLOTS[slot] + ".sav"
	
func save_file_exists(slot: int) -> bool:
	return FileAccess.file_exists(get_file_name(slot))

func create_new_game_save(slot: int) -> void:
	current_slot = slot
	discovered_areas.clear()
	persistent_data.clear()
	discovered_areas.append(new_game_scene)
	
	save_data = {
		"scene_path": new_game_scene,
		"hp": 100.0,
		"max_hp": 100.0,
		"dash": true,
		"double_jump": false,
		"ground_slam": false,
		"discovered_areas": discovered_areas,
		"persistent_data": persistent_data
	}
	write_to_file()
	load_game(slot)

func save_game() -> void:
	var player: Player = get_tree().get_first_node_in_group("player") as Player
	if not player:
		return
		
	save_data = {
		"scene_path": SceneManager.current_scene_uid,
		"x": player.global_position.x,
		"y": player.global_position.y,
		"hp": player.hp,
		"max_hp": player.max_hp,
		"dash": player.dash,
		"double_jump": player.double_jump,
		"ground_slam": player.ground_slam,
		"discovered_areas": discovered_areas,
		"persistent_data": persistent_data
	}
	write_to_file()
	
func write_to_file() -> void:
	var save_file = FileAccess.open(get_file_name(), FileAccess.WRITE)
	if save_file:
		var json_string: String = JSON.stringify(save_data)
		save_file.store_line(json_string)
		
func load_game(slot: int = current_slot) -> void:
	current_slot = slot
	if not FileAccess.file_exists(get_file_name()):
		return
	
	var save_file = FileAccess.open(get_file_name(), FileAccess.READ)
	if not save_file:
		return
	
	var json_string: String = save_file.get_line()
	var parsed = JSON.parse_string(json_string)
	if not parsed is Dictionary:
		return
	save_data = parsed
	
	persistent_data = save_data.get("persistent_data", {})
	discovered_areas = save_data.get("discovered_areas", [])
	
	var target_scene: String = save_data.get("scene_path", new_game_scene)
	SceneManager.transition_scene(target_scene, "", Vector2.ZERO, "up")
	
	await SceneManager.new_scene_ready
	setup_player()
	
func setup_player() -> void:
	var player: Player = null
	
	while player == null:
		await get_tree().process_frame
		player = get_tree().get_first_node_in_group("player")
		
	player.max_hp = save_data.get("max_hp", 100.0)
	player.hp = save_data.get("hp", 100.0)
	
	player.dash = save_data.get("dash", true)
	player.double_jump = save_data.get("double_jump", false)
	player.ground_slam = save_data.get("ground_slam", false)
	player.dead = false
	player.set_physics_process(true)
	player.set_process_unhandled_input(true)
	
	player.can_dash = true
	player.dash_cd_timer = 0.0
	
	if save_data.has("x") and save_data.has("y"):
		player.global_position = Vector2(
			save_data["x"],
			save_data["y"]
		)

func on_scene_entered(scene_uid: String) -> void:
	if not discovered_areas.has(scene_uid):
		discovered_areas.append(scene_uid)

func set_persistent_value(key: String, value: Variant) -> void:
	persistent_data[key] = value

func get_persistent_value(key: String, default: Variant = null) -> Variant:
	return persistent_data.get(key, default)
	
