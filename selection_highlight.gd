extends Node2D

var selecting := false
var selection_start := Vector2.ZERO
var selection_end := Vector2.ZERO

var selected_cells: Array[Vector2i] = []
var tile_size := Vector2(64, 64)

func start_selection(position: Vector2):
	selecting = true
	selection_start = position
	selection_end = position
	queue_redraw()
	
func update_selection(position: Vector2):
	selection_end = position
	queue_redraw()
	
func finish_selection():
	selecting = false
	queue_redraw()
	
func clear_selection():
	selecting = false
	queue_redraw()
	
func _draw():
	if selecting:
		var rect = Rect2(selection_start, selection_end - selection_start).abs()
		draw_rect(rect, color(0.2, 0.6, 1.0, 0.2), true)
		draw_rect(rect, Color(0.2, 0.7, 1.0, 1.0), false, 2.0)
		
	for cell in selected_cells:
