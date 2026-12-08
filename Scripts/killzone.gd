extends Area2D

@export var damage: float = 20.0

func _on_body_entered(body: Node2D) -> void:
	print("in")
	if body.is_in_group("player"):
		print("entered hitbox")
		body.take_damage(damage)
