extends Area2D

@export var damage: float = 20.0

func _on_body_entered(body: CharacterBody2D) -> void:
	print("in")
	if body == get_tree().get_first_node_in_group("player"):
		print("entered hitbox")
		body.hp -= damage
		if body.hp <= 0.0:
			print("bro ded")
			body.hp = body.max_hp
			get_tree().reload_current_scene()
