extends CanvasLayer

func _unhandled_input(event: InputEvent) -> void:
	if not Input.is_action_just_pressed("ui_cancel"):
		return
	if get_tree().get_first_node_in_group("Player") == null:
		return
	
	visible = not visible
	get_tree().paused = visible
	
	if visible: 
		$PauseMenu.visible = true
		$ConfirmationMenu.visible = false
		$PauseMenu/ResumeGameButton.grab_focus()
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_tree().get_first_node_in_group("Player") == null:
		return
	

func _on_resume_game_button_pressed() -> void:
	visible = false


func _on_quit_game_button_pressed() -> void:
	pass # Replace with function body.
