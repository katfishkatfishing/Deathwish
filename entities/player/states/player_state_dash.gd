extends PlayerState

@export var dash_speed: float = 450.00
@export var dash_length: float = 0.25

var dash_timer: float = 0.00
var dash_direction: int = 0 # 1 = right, -1 = left
 
func enter() -> void:
	dash_timer = dash_length
	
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

func exit() -> void:
	player.gravity_multiplier = 1.0
	player.velocity.x = player.direction.x * player.move_speed
	
	player.dash_cd_timer = player.dash_cd

func physics_process(_delta: float) -> PlayerState:
	dash_timer -= _delta
	player.velocity.x = dash_speed * dash_direction
	player.velocity.y = 0.0
	player.sprite.play("Dash(" + player.facing_direction + ")")
	if dash_timer <= 0.0:
		if player.is_on_floor():
			return run if player.direction.x != 0.0 else idle
		return fall
	return next_state
	
