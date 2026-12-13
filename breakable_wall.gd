extends StaticBody2D

@export var minimum_break_speed := 1800.0

var broken := false

func try_break(player, impact_speed):
	if broken:
		return
		 
	if absf(impact_speed) >= minimum_break_speed:
		broken = true
		queue_free()
