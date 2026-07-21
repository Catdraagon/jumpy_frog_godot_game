extends CharacterBody2D

const JUMP_VELOCITY = -400.0

var play_death_sound : bool = false

var corpse_spawned : bool = false

func _ready() -> void:
	add_to_group("Player")
	$Area2D.add_to_group("Player")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	if play_death_sound:
		play_death_sound = false
		$AudioStreamPlayerDeath.play()
	
	if !GlobalVars.frog_is_alive and !corpse_spawned:
		corpse_spawned = true
		spawn_corpse()
		return
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("ui_up") or Input.is_action_just_pressed("ui_click"):
		velocity.y = JUMP_VELOCITY
		$AudioStreamPlayer.pitch_scale = randf_range(0.8, 1.2)
		$AudioStreamPlayer.play()
		
	if Input.is_action_just_pressed("ui_down") or Input.is_action_just_pressed("ui_right_click"):
		velocity.y = -JUMP_VELOCITY * 2
		$AudioStreamPlayer3.pitch_scale = randf_range(0.5, 1.5)
		$AudioStreamPlayer3.play()

	move_and_slide()


func _on_area_2d_area_entered(area: Area2D) -> void:
	print("Player has sensed area")
	if area.is_in_group("Pipe"):
		print("Player has entered a pipe")
		if !corpse_spawned:
			play_death_sound = true
			spawn_corpse()
		GlobalVars.frog_is_alive = false

func spawn_corpse():
	play_death_sound = true
	$AnimatedSprite2D.visible = false
	$CPUParticles2D.emitting = true
