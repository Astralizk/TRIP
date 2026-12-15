extends Node2D

var selecting := false
var selection_start := Vector2.ZERO
var selection_end := Vector2.ZERO

var selected_cells: Array[Vector2i] = []
var tile_size := Vector2(8, 8)

func start_selection(position: Vector2):
	selecting = true
	selection_start = position
	selection_end = position
	queue_redraw()
	
func update_selection(position: Vector2):
	selection_end = position
	queue_redraw()
	
func finish_selection():
	queue_redraw()
	
func set_selected_cells(cells: Array[Vector2i]):
	selected_cells = cells.duplicate()
	queue_redraw()
	
func clear_selection():
	selecting = false
	queue_redraw()
	selected_cells.clear()
	
func _draw():
	if selecting:
		var rect = Rect2(selection_start, selection_end - selection_start).abs()
		draw_rect(rect, Color(0.2, 0.6, 1.0, 0.2), true)
		draw_rect(rect, Color(0.2, 0.7, 1.0, 1.0), false, 2.0)
		
	for cell in selected_cells:
		var position = Vector2(cell) * tile_size
		
		draw_rect(Rect2(position, tile_size), Color(0.2, 0.6, 1.0, 0.25), true)
		draw_rect(Rect2(position, tile_size), Color(0.2, 0.7, 1.0, 1.0), false, 2.0)
