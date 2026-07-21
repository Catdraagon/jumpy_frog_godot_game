extends Control

func _ready() -> void:
	%NormalButton.button_pressed = true
	GlobalVars.frog_is_alive = true
	GlobalVars.difficulty = 2.0
	GlobalVars.points = 0

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/world.tscn")
	$AudioStreamPlayer2.play()


func _on_quit_button_pressed() -> void:
	get_tree().quit()
	$AudioStreamPlayer2.play()


func _on_difficulty_button_pressed() -> void:
	$DifficultySelect.visible = true
	$AudioStreamPlayer2.play()


func _on_easy_button_pressed() -> void:
	$AudioStreamPlayer2.play()
	GlobalVars.difficulty = 1.0
	%NormalButton.button_pressed = false
	%PainButton.button_pressed = false


func _on_normal_button_pressed() -> void:
	$AudioStreamPlayer2.play()
	GlobalVars.difficulty = 2.0
	%EasyButton.button_pressed = false
	%PainButton.button_pressed = false


func _on_pain_button_pressed() -> void:
	$AudioStreamPlayer2.play()
	GlobalVars.difficulty = 3.0
	%EasyButton.button_pressed = false
	%NormalButton.button_pressed = false


func _on_back_button_pressed() -> void:
	$AudioStreamPlayer2.play()
	$DifficultySelect.visible = false
