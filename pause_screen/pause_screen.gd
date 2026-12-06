extends CanvasLayer

func _unhandled_input(_event: InputEvent) -> void:
	if not Input.is_action_just_pressed("ui_cancel"):
		return
	if get_tree().get_first_node_in_group("player") == null:
		return
	
	visible = not visible
	get_tree().paused = visible
	
	if visible: 
		$PauseMenu.visible = true
		$QuitGameConfirmation.visible = false
		$MainMenuConfirmation.visible = false
		$PauseMenu/ResumeGameButton.grab_focus()

func _on_resume_game_button_pressed() -> void:
	visible = false
	get_tree().paused = false


func _on_quit_game_button_pressed() -> void:
	$PauseMenu.hide()
	$QuitGameConfirmation.show()
	$QuitGameConfirmation/ForButtons/NoButton.grab_focus()

func _on_yes_button_pressed() -> void:
	get_tree().quit()


func _on_no_button_pressed() -> void:
	$QuitGameConfirmation.hide()
	$PauseMenu.show()
	$PauseMenu/ResumeGameButton.grab_focus()

func _on_main_menu_button_pressed() -> void:
	$PauseMenu.hide()
	$MainMenuConfirmation.show()
	$MainMenuConfirmation/Control/MMNoButton.grab_focus()


func _on_mm_yes_button_pressed() -> void:
	get_tree().paused = false
	visible = false
	var player = get_tree().get_first_node_in_group("player")
	if player:
		player.queue_free()
	SceneManager.transition_scene("res://title_screen/title_screen.tscn", "", Vector2.ZERO, "up")


func _on_mm_no_button_pressed() -> void:
	$MainMenuConfirmation.hide()
	$PauseMenu.show()
	$PauseMenu/ResumeGameButton.grab_focus()
