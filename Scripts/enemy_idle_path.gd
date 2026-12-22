extends Node2D

const Speed = 60
const Chase_speed = 100
var direction = 1
var player: CharacterBody2D = null

@export var damage_amount: float = 5

@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _process(delta: float) -> void:
	if player != null:
		direction= sign(player.global_position.x - global_position.x)
		
		if direction == 1 and ray_cast_right.is_colliding():
			direction = 0
		elif direction == -1 and ray_cast_left.is_colliding():
			direction = 0
		
		position.x += direction * Speed * delta
		
		if direction != 0:
			animated_sprite_2d.flip_h = direction < 0
	else:
		if ray_cast_left.is_colliding():
			direction = 1
			animated_sprite_2d.flip_h = false
		if ray_cast_right.is_colliding():
			direction = -1
			animated_sprite_2d.flip_h = true
		
		position.x += direction * Speed * delta


func _on_sensebox_body_entered(body: Node2D) -> void:
	print("entered")
	if body.is_in_group("player"):
		player = body

func _on_sensebox_body_exited(body: Node2D) -> void:
	print("exited")
	if body == player:
		player = null
