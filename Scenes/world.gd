extends Node2D

var pipe_node = load("res://Scenes/pipe.tscn")

func _ready() -> void:
	if not GlobalVars.difficulty == 0.5:
		$Timer.wait_time = 1.5 / GlobalVars.difficulty
	if GlobalVars.difficulty == 1.0:
		$EasyMusicPlayer.play()
	elif GlobalVars.difficulty == 2.0:
		$NormalMusicPlayer.play()
	elif GlobalVars.difficulty == 3.0:
		$PainMusicPlayer.play()
		
	if !load_from_file():
		save_to_file(0)
	else:
		rewrite_highscore()

func _game_finished():
	pass
	#add later, show a win screen

func _on_timer_timeout() -> void:
	var new_pipe = pipe_node.instantiate()
	new_pipe.global_position.x = 1035.5
	if GlobalVars.difficulty == 1.0:
		new_pipe.global_position.y = 165 + randi_range(0, 200)
	else:
		new_pipe.global_position.y = 165 + randi_range(0, 100)
	new_pipe.scale.x = 3.75
	new_pipe.scale.y = 3.75
	$PipesLayer.add_child(new_pipe)
	
func save_to_file(content):
	if GlobalVars.difficulty == 1.0:
		var file = FileAccess.open("user://easy_mode.dat", FileAccess.WRITE)
		file.store_16(content)
	elif GlobalVars.difficulty == 2.0:
		var file = FileAccess.open("user://normal_mode.dat", FileAccess.WRITE)
		file.store_16(content)
	else:
		var file = FileAccess.open("user://pain_mode.dat", FileAccess.WRITE)
		file.store_16(content)
	
func load_from_file():
	if GlobalVars.difficulty == 1.0:
		var file = FileAccess.open("user://easy_mode.dat", FileAccess.READ)
		if file:
			var content = file.get_16()
			return content
	elif GlobalVars.difficulty == 2.0:
		var file = FileAccess.open("user://normal_mode.dat", FileAccess.READ)
		if file:
			var content = file.get_16()
			return content
	else:
		var file = FileAccess.open("user://pain_mode.dat", FileAccess.READ)
		if file:
			var content = file.get_16()
			return content
	
func _process(delta: float) -> void:
	%PointsLabel.text = str(GlobalVars.points)
	if GlobalVars.points > load_from_file():
		save_to_file(GlobalVars.points)
		rewrite_highscore()
	
	if GlobalVars.frog_is_alive == false:
		%PointsText.visible = false
		%PointsLabel.visible = false
		$GameOverScreen.visible = true
		%PointsLabel2.text = str(GlobalVars.points)
		if GlobalVars.points > load_from_file():
			save_to_file(GlobalVars.points)
			rewrite_highscore()
		return
	
	if Input.is_action_just_pressed("ui_escape"):
		if $PauseMenu.visible:
			get_tree().paused = false
			$PauseMenu.visible = false
		else:
			$PauseMenu.visible = true
			get_tree().paused = true


func _on_continue_button_pressed() -> void:
	$PauseMenu.visible = false
	get_tree().paused = false

func _on_quit_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")
	if GlobalVars.points > load_from_file():
		save_to_file(GlobalVars.points)
		rewrite_highscore()

func _on_quit_button_pressed() -> void:
	get_tree().quit()
	if GlobalVars.points > load_from_file():
		save_to_file(GlobalVars.points)
		rewrite_highscore()

func _on_restart_button_pressed() -> void:
	GlobalVars.frog_is_alive = true
	GlobalVars.points = 0
	get_tree().paused = false
	get_tree().reload_current_scene()
	if GlobalVars.points > load_from_file():
		save_to_file(GlobalVars.points)
		rewrite_highscore()

func _on_pause_button_pressed() -> void:
	if GlobalVars.frog_is_alive:
		if $PauseMenu.visible:
			get_tree().paused = false
			$PauseMenu.visible = false
		else:
			$PauseMenu.visible = true
			get_tree().paused = true
			
func rewrite_highscore():
	%HighscoreLabel.text = str(load_from_file())
