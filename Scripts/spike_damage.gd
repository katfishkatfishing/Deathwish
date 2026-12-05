extends Area2D

@export var damage_amount: float = 50.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# Check if the body is the player (using your group)
	if body.is_in_group("player"):
		if body.has_method("take_damage"):
			body.take_damage(damage_amount)
		else:
			# Fallback: Directly subtract HP if function doesn't exist yet
			body.hp -= damage_amount
			Messages.player_health_changed.emit(body.hp, body.max_hp)
