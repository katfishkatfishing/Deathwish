class_name PlayerStateIdle
extends PlayerState

@export var deceleration: float = 1500.0

func enter() -> void:
	#when idle stopp movemment
	player.sprite.play("Idle(" + player.facing_direction + ")")
	
func handle_input(event: InputEvent) -> PlayerState:
	#jumpp when stationary
	if event.is_action_pressed("jump"):
		return jump
	if event.is_action_pressed("dash") and player.can_do_dash():
		return dash
	return next_state

func process(_delta: float) -> PlayerState:
	#transition to run if input
	if player.direction.x != 0.0:
		return run
	elif player.direction.y >= 0.5:
		return crouch
	return next_state
	
func physics_process(delta: float) -> PlayerState:
	#fall if floor gon
	if not player.is_on_floor():
		return fall
	#make sure velo is 0
	player.velocity.x = move_toward(player.velocity.x, 0.0, deceleration * delta)
	#continuously update player facing direction
	player.sprite.play("Idle(" + player.facing_direction + ")")
	return next_state
