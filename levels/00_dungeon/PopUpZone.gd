extends Area2D

@onready var pop_up_label: Label = $Label

# Keep track of active tweens so they don't fight each other if the player runs in and out quickly
var current_tween: Tween = null

func _ready() -> void:
	# Ensure text is completely transparent and hidden at start
	pop_up_label.modulate.a = 0.0
	pop_up_label.visible = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		pop_up_label.visible = true
		
		# Kill any ongoing fade animation
		if current_tween and current_tween.is_valid():
			current_tween.kill()
		
		# Fade in to alpha 1.0 over 0.3 seconds
		current_tween = create_tween()
		current_tween.tween_property(pop_up_label, "modulate:a", 1.0, 0.3)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		# Kill any ongoing fade animation
		if current_tween and current_tween.is_valid():
			current_tween.kill()
		
		# Fade out to alpha 0.0 over 0.3 seconds, then hide the label
		current_tween = create_tween()
		current_tween.tween_property(pop_up_label, "modulate:a", 0.0, 0.3)
		current_tween.tween_callback(func(): pop_up_label.visible = false)
