extends PlayerState

@export var dash_speed: float = 450.00
@export var dash_length: float = 0.25
@export var jump_buffer: float = 0.1

var dash_timer: float = 0.00
var dash_direction: int = 0 # 1 = right, -1 = left
var jump_buffer_timer: float = 0.0
 
func enter() -> void:
	dash_timer = dash_length
	jump_buffer_timer= 0.0
	
	if player.direction.x != 0.0:
		dash_direction = sign(player.direction.x)
	elif player.facing_direction == "Right":
		dash_direction = 1.0
	else: 
		dash_direction = -1.0
		
	player.gravity_multiplier = 0.0
	player.velocity.y = 0.0
	player.velocity.x = dash_speed * dash_direction
	player.sprite.play("Dash(" + player.facing_direction + ")")
	
	player.can_dash = false

func handle_input(event: InputEvent) -> PlayerState:
	if event.is_action_pressed("jump"):
		jump_buffer_timer = jump_buffer
	return next_state


func exit() -> void:
	player.gravity_multiplier = 1.0
	player.velocity.x = player.direction.x * player.move_speed
	
	player.dash_cd_timer = player.dash_cd

func physics_process(_delta: float) -> PlayerState:
	dash_timer -= _delta
	jump_buffer_timer -= _delta
	
	if jump_buffer_timer > 0.0 and dash_timer <= 0.08 and player.is_on_floor():
		return jump
	
	if dash_timer <= 0.0:
		if player.is_on_floor():
			if jump_buffer_timer > 0.0:
				return jump
			return run if player.direction.x != 0.0 else idle
		return fall
	
	player.velocity.x = dash_speed * dash_direction
	player.velocity.y = 0.0
	player.sprite.play("Dash(" + player.facing_direction + ")")
	if dash_timer <= 0.0:
		if player.is_on_floor():
			return run if player.direction.x != 0.0 else idle
		return fall
	return next_state
	
