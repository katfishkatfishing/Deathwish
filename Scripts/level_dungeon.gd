extends Node2D

@onready var animation_player = $TransitionLayer/AnimationPlayer
@onready var teleport_destination = $TeleportDestination 
@onready var canvas_modulate = $CanvasModulate 

# lighting colors
const NORMAL_LIGHT = Color(1, 1, 1, 1)          # Fully lit (white)
const DARK_LIGHT = Color(0.07, 0.07, 0.12, 1)    # Dark room tint (night/cave)

func _ready() -> void:
	var is_dark: bool = SaveManager.get_persistent_value("dungeon_dark", false)
	apply_lighting(is_dark)

func get_active_player() -> Node2D:
	for p in get_tree().get_nodes_in_group("player"):
		if not p.is_queued_for_deletion():
			return p
	return null

func apply_lighting(is_dark: bool) -> void:
		canvas_modulate.color = DARK_LIGHT if is_dark else NORMAL_LIGHT
		var active_player := get_active_player()
		if active_player:
			var torch := active_player.get_node_or_null("PointLight2D") as PointLight2D
			if torch:
				torch.enabled = is_dark

func _on_teleport_zone_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		# 1. Fade to black
		animation_player.play("fade_to_black")
		await animation_player.animation_finished
		
		# 2. Teleport player position
		body.global_position = teleport_destination.global_position
		
		# 3. SWITCH LIGHTING AND TURN ON TORCH (while screen is completely black)
		# kk chill i wont fk it up again
		SaveManager.set_persistent_value("dungeon_dark", true)
		apply_lighting(true)
		
		# 4. Fade back in (revealing the dark room and torch light)
		animation_player.play("fade_to_normal")
