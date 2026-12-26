extends Node2D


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
