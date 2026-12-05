extends Node2D

@onready var animation_player = $TransitionLayer/AnimationPlayer
@onready var player = $Player
@onready var teleport_destination = $TeleportDestination 
@onready var canvas_modulate = $CanvasModulate 

# Reference your player's PointLight2D (adjust path if needed, e.g., $Player/PointLight2D)
@onready var player_torch = $Player/PointLight2D

# Define your lighting colors
const NORMAL_LIGHT = Color(1, 1, 1, 1)          # Fully lit (white)
const DARK_LIGHT = Color(0.07, 0.07, 0.12, 1)    # Dark room tint (night/cave)

func _on_teleport_zone_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		# 1. Fade to black
		animation_player.play("fade_to_black")
		await animation_player.animation_finished
		
		# 2. Teleport player position
		body.global_position = teleport_destination.global_position
		
		# 3. SWITCH LIGHTING AND TURN ON TORCH (while screen is completely black)
		canvas_modulate.color = DARK_LIGHT
		player_torch.enabled = true # Turns on the torch light in the dark room
		
		# 4. Fade back in (revealing the dark room and torch light)
		animation_player.play("fade_to_normal")
