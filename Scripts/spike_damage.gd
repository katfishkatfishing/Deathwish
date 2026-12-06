extends Area2D

@export var damage_amount: float = 5.0
@onready var damage_timer: Timer = $Timer

# Keep track of the player currently touching the spike
var target_body: Node2D = null

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	damage_timer.timeout.connect(_on_damage_timer_timeout)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		target_body = body
		# Deal damage immediately on touch
		_inflict_damage()
		# Start the repeating timer for continuous damage
		damage_timer.start()

func _on_body_exited(body: Node2D) -> void:
	if body == target_body:
		target_body = null
		damage_timer.stop()

func _inflict_damage() -> void:
	if target_body and is_instance_valid(target_body):
		if target_body.has_method("take_damage"):
			target_body.take_damage(damage_amount)
		else:
			target_body.hp -= damage_amount
			Messages.player_health_changed.emit(target_body.hp, target_body.max_hp)

func _on_damage_timer_timeout() -> void:
	# Called repeatedly every 0.5 seconds while the player stays inside
	_inflict_damage()
