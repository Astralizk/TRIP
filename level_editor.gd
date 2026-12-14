
extends Node2D

@onready var tile_selector = $UI/TilePalette/VBoxContainer/TileSelector
@onready var tile_map = $World/TileMap
@onready var selection_highlight = $World/SelectionHighlight

var selected_source_id := -1
var selected_atlas_cords := Vector2i(-1, -1)
var current_tool := "paint"
var is_selecting := false
var selected_cells: Array[Vector2i] = []
var selection_start := Vector2.ZERO

func _ready():
	var tile_set = tile_map.tile_set

	if tile_set == null:
		return
	tile_selector.clear()

	for i in range(tile_set.get_source_count()):
		var source_id = tile_set.get_source_id(i)
		var source = tile_set.get_source(source_id)

		if source is TileSetAtlasSource:

			for tile_index in range(source.get_tiles_count()):
				var atlas_coords = source.get_tile_id(tile_index)

				var item_name = "Source %s | Tile %s" % [
					source_id,
					atlas_coords
				]

				tile_selector.add_item(item_name)


func _on_tile_selector_item_selected(index: int) -> void:
	var tile_set = tile_map.tile_set
	var current_index := 0
	
	for i in range(tile_set.get_source_count()):
		var source_id = tile_set.get_source_id(i)
		var source = tile_set.get_source(source_id)
		
		if source is TileSetAtlasSource:
			for tile_index in range(source.get_tiles_count()):
				if current_index == index:
					selected_source_id = source_id
					selected_atlas_cords = source.get_tile_id(tile_index)
					return
			
				current_index += 1
				
func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				if current_tool == "select":
					start_selection()
				else:
					use_tool()
			else:
				if is_selecting:
					finish_selection()
					
	elif event is InputEventMouseMotion:
			if is_selecting:
				var mouse_position = tile_map.to_local(get_global_mouse_position())
				selection_highlight.update_selection(mouse_position)
				
			elif Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
				use_tool()
func use_tool():
	match current_tool:
		"paint":
			paint_tile()
		"erase":
			erase_tile()
	
# PAINT
func paint_tile():
	if selected_source_id == -1:
		return

	var mouse_position = tile_map.to_local(get_global_mouse_position())
	var cell = tile_map.local_to_map(mouse_position)

	tile_map.set_cell(
		0,
		cell,
		selected_source_id,
		selected_atlas_cords
	)


func erase_tile():
	var mouse_position = tile_map.to_local(get_global_mouse_position())
	var cell = tile_map.local_to_map(mouse_position)

	tile_map.erase_cell(0, cell)

func start_selection():
	is_selecting = true
	selected_cells.clear()

	selection_start = tile_map.to_local(
		get_global_mouse_position()
	)

	selection_highlight.start_selection(selection_start)


func finish_selection():
	is_selecting = false

	var mouse_position = tile_map.to_local(
		get_global_mouse_position()
	)

	var start_cell = tile_map.local_to_map(selection_start)
	var end_cell = tile_map.local_to_map(mouse_position)

	var min_x = mini(start_cell.x, end_cell.x)
	var max_x = maxi(start_cell.x, end_cell.x)
	var min_y = mini(start_cell.y, end_cell.y)
	var max_y = maxi(start_cell.y, end_cell.y)

	selected_cells.clear()

	for x in range(min_x, max_x + 1):
		for y in range(min_y, max_y + 1):
			var cell = Vector2i(x, y)

			if tile_map.get_cell_source_id(0, cell) != -1:
				selected_cells.append(cell)

	selection_highlight.finish_selection()

	print("SELECTED CELLS: ", selected_cells)
	print("TOTAL SELECTED: ", selected_cells.size())

func _on_erase_button_pressed() -> void:
	current_tool = "erase"
	print("TOOL: ERASE")


func _on_paint_button_pressed() -> void:
	current_tool = "paint"
	print("TOOL: PAINT")


func _on_select_button_pressed() -> void:
	current_tool = "select"
	print("TOOL: SELECT")
