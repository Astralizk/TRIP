extends Camera2D


@export var pan_speed := 1.0
@export var zoom_speed := 0.1
@export var min_zoom := 0.25
@export var max_zoom := 2.0

var dragging := false
var last_mouse_position := Vector2.ZERO

func _input(event):
	if event is InputEventMouseButton:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_MIDDLE:
				dragging = event.pressed
				
			elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
				zoom += Vector2.ONE * zoom_speed
			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				zoom -= Vector2.ONE * zoom_speed
				
			zoom.x = clamp(zoom.x, min_zoom, max_zoom)
			zoom.y = clamp(zoom.y, min_zoom, max_zoom)
			
	if event is InputEventMouseMotion and dragging:
		var mouse_delta = event.relative
		global_position -= mouse_delta * pan_speed
