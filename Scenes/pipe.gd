extends Node2D

func _ready() -> void:
	add_to_group("Pipe")

func _process(delta: float) -> void:
	position.x -= 300.0 * delta * GlobalVars.difficulty

func _on_area_2d_area_entered(area: Area2D) -> void:
	print("Pipe has sensed area")
	if !area.is_in_group("Pipe"):
		print("Pipe has entered player")
		GlobalVars.frog_is_alive = false


func _on_point_sensor_area_entered(area: Area2D) -> void:
	if !area.is_in_group("Pipe"):
		GlobalVars.points += 1
