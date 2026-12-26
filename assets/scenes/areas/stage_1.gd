extends Node2D

@onready var gate: StaticBody2D = get_tree().current_scene.find_child("Gate", true, false)
@onready var player = $Character

var first_trip_done := false
var trip_tutorial_active := false

func show_first_trip_tutorial():
	if first_trip_done:
		return

	first_trip_done = true
	trip_tutorial_active = true

	Engine.time_scale = 0.15


func finish_first_trip_tutorial():
	if not trip_tutorial_active:
		return

	trip_tutorial_active = false
	Engine.time_scale = 1.0 


func _on_throw_switch_area_entered(area: Area2D):
	if gate:
		gate.queue_free()
	else:
		print("gate ate found")
