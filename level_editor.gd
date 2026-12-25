
extends Node2D

@onready var tile_map = $World/TileMap
@onready var selection_highlight = $World/SelectionHighlight
@onready var spawn_point = $World/SpawnPoint

@onready var object_search = $UI/ObjectBrowser/VBoxContainer/SearchInput
@onready var category_filter = $UI/ObjectBrowser/VBoxContainer/CategoryFilter
@onready var object_results = $UI/ObjectBrowser/VBoxContainer/ObjectResults
@onready var object_palette = $UI/ObjectBrowser/VBoxContainer/HSeparator/VBoxContainer/ObjectPalette

var selected_source_id := -1
var selected_atlas_cords := Vector2i(-1, -1)
var current_tool := "paint"
var placing_spawn := false
var is_selecting := false
var selected_cells: Array[Vector2i] = []
var selection_start := Vector2.ZERO
var selected_objects: Array[Node2D] = []
var clipboard: Array = []
var is_moving := false
var move_start_cell := Vector2i.ZERO
var moving_tiles: Array = []
var undo_stack: Array = []
var redo_stack: Array = []
var is_drawing := false

var object_registry = [
	{"name": "Testing Dummy", "category": "Enemies", "path": "res://assets/enemies/TestingDummy.tscn"},
	{"name": "Enemy", "category": "Enemies", "path": "res://assets/scenes/areas/enemy.tscn"},
	{"name": "Breakable Wall", "category": "Objects", "path": "res://assets/scenes/areas/breakable_wall.tscn"},
	{"name": "Dash Refill", "category": "Objects", "path": "res://assets/scenes/areas/dash_refill.tscn"}
]

var filter_objects = []
var added_objects = []
var selected_object = null
var placed_objects: Array[Node2D] = []
var selected_object_instance: Node2D = null
var is_moving_object := false
var object_move_offset := Vector2.ZERO
var moving_objects: Array = []

func _ready():
	category_filter.clear()
	category_filter.add_item("All")
	category_filter.add_item("Tiles")
	category_filter.add_item("Enemies")
	category_filter.add_item("Objects")
	
	category_filter.select(0)
	
	object_search.text_changed.connect(_on_object_search_changed)
	category_filter.item_selected.connect(_on_category_selected)
	object_results.item_selected.connect(_on_object_selected)
	object_palette.item_selected.connect(_on_palette_selected)
	
	register_tiles()
	refresh_object_browser()
func _on_palette_selected(index: int):
	selected_object = added_objects[index]
	current_tool = "object"
	print("Selected object:", selected_object["name"])
func register_tiles():
	var tile_set = tile_map.tile_set
	if tile_set == null:
		return
		
	for i in range(tile_set.get_source_count()):
		var source_id = tile_set.get_source_id(i)
		var source = tile_set.get_source(source_id)
		
		if source is TileSetAtlasSource:
			for tile_index in range(source.get_tiles_count()):
				var atlas_coords = source.get_tile_id(tile_index)
				
				object_registry.append({
					"name": "Tile | Source %s | %s" % [source_id, atlas_coords],
					"category": "Tiles",
					"source_id": source_id,
					"atlas_coords": atlas_coords
				})
func begin_move():
	moving_tiles.clear()
	moving_objects.clear()
	
	for cell in selected_cells:
		moving_tiles.append({"cell": cell, "source_id": tile_map.get_cell_source_id(0, cell), "atlas_coords": tile_map.get_cell_atlas_coords(0, cell), "alternative": tile_map.get_cell_alternative_tile(0, cell)})
	
	for obj in selected_objects:
		if is_instance_valid(obj):
			moving_objects.append({
				"object": obj,
				"position": obj.global_position
			})
	move_start_cell = tile_map.local_to_map(tile_map.to_local(get_global_mouse_position()))
	is_moving = true

func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				if placing_spawn:
					placing_spawn = false
					update_spawn_position()
				elif current_tool == "select":
					if not select_object_at_mouse():
						selected_object_instance = null
					var mouse_position = tile_map.to_local(get_global_mouse_position())
					var cell = tile_map.local_to_map(mouse_position)
					
					if selected_cells.has(cell):
						begin_move()
					else:
						start_selection()
				else:
					if current_tool == "object":
						place_object()
					else:
						save_undo_state()
						is_drawing = true
						use_tool()
			else:
				is_drawing = false
				
				if is_moving_object:
					is_moving_object = false
				
				elif is_moving:
					finish_move()
					
				elif is_selecting:
					finish_selection()
					
	elif event is InputEventMouseMotion:
		
		if placing_spawn:
			update_spawn_position()
			
		if is_moving_object:
			if is_instance_valid(selected_object_instance):
				selected_object_instance.global_position = get_global_mouse_position() - object_move_offset
			
		if is_moving:
			update_move()
		
		elif is_selecting:
			var mouse_position = tile_map.to_local(get_global_mouse_position())
			selection_highlight.update_selection(mouse_position)
			
		elif is_drawing and current_tool != "object":
			use_tool()
			
func use_tool():
	match current_tool:
		"paint":
			paint_tile()
		"erase":
			erase_tile()
		"object":
			place_object()
# PLACE Object

func place_object():
	if selected_object == null:
		return
		
	var scene = load(selected_object["path"])
	if scene == null:
		print("couldnt load object: ", selected_object["path"])
		return
		
	var instance = scene.instantiate()
	if not instance is Node2D:
		instance.queue_free()
		return
		
	var mouse_position = tile_map.to_local(get_global_mouse_position())
	var cell = tile_map.local_to_map(mouse_position)
	var tile_data = tile_map.get_cell_tile_data(0, cell)
	print("cell:", cell)
	print("tile data:", tile_data)
	if tile_data != null and tile_data.get_collision_polygons_count(0) > 0:
		print("Cannot place object here - tile has collision!")
		instance.queue_free()
		return
	
	instance.position = tile_map.map_to_local(cell)
	$World.add_child(instance)
	instance.add_to_group("editor_objects")
	
	instance.set_meta("scene_path", selected_object["path"])
	placed_objects.append(instance)
	print("placed :", selected_object["name"])
# paiNt
func paint_tile():
	if selected_source_id == -1:
		return

	var mouse_position = tile_map.to_local(get_global_mouse_position())
	var cell = tile_map.local_to_map(mouse_position)
	
	var tile_data = tile_map.get_cell_tile_data(0, cell)

	print("CELL: ", cell)
	print("TILE DATA: ", tile_data)

	if tile_data != null:
		print("COLLISION POLYGONS: ", tile_data.get_collision_polygons_count(0))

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
	selected_objects.clear()
	
	for x in range(min_x, max_x + 1):
		for y in range(min_y, max_y + 1):
			var cell = Vector2i(x, y)

			if tile_map.get_cell_source_id(0, cell) != -1:
				selected_cells.append(cell)
	var top_left = tile_map.to_global(tile_map.map_to_local(Vector2i(min_x, min_y)))
	var bottom_right = tile_map.to_global(tile_map.map_to_local(Vector2i(max_x + 1, max_y + 1)))
	var rect = Rect2(top_left, bottom_right - top_left).abs()
	for obj in placed_objects:
		if is_instance_valid(obj) and rect.has_point(obj.global_position):
			selected_objects.append(obj)
			
	selection_highlight.finish_selection()
	selection_highlight.set_selected_cells(selected_cells)

	print("SELECTED CELLS: ", selected_cells)
	print("SELECTED OBJECTS: ", selected_objects.size())
	print("TOTAL SELECTED: ", selected_cells.size())

func update_move():
	var mouse_position = tile_map.to_local(get_global_mouse_position())
	var current_cell = tile_map.local_to_map(mouse_position)
	var offset = current_cell - move_start_cell
	
	var new_cells: Array[Vector2i] = []
	for tile in moving_tiles:
		new_cells.append(tile["cell"] + offset)
		
	selection_highlight.set_selected_cells(new_cells)
	
	var pixel_offset = tile_map.to_global(tile_map.map_to_local(offset)) - tile_map.to_global(tile_map.map_to_local(Vector2i.ZERO))
	
	for obj_data in moving_objects:
		var obj = obj_data["object"]
		if is_instance_valid(obj):
			obj.global_position = obj_data["position"] + pixel_offset
func finish_move():
	var mouse_position = tile_map.to_local(get_global_mouse_position())
	var current_cell = tile_map.local_to_map(mouse_position)
	var offset = current_cell - move_start_cell
	
	save_undo_state()
	
	for tile in moving_tiles:
		tile_map.erase_cell(0, tile["cell"])
	
	selected_cells.clear()
	
	for tile in moving_tiles:
		var new_cell = tile["cell"] + offset
		
		tile_map.set_cell(0, new_cell, tile["source_id"], tile["atlas_coords"], tile["alternative"])
		selected_cells.append(new_cell)
		
	moving_tiles.clear()
	is_moving = false
	
	selection_highlight.set_selected_cells(selected_cells)
func _on_erase_button_pressed() -> void:
	current_tool = "erase"
	print("TOOL: ERASE")


func _on_paint_button_pressed() -> void:
	current_tool = "paint"
	print("TOOL: PAINT")


func _on_select_button_pressed() -> void:
	current_tool = "select"
	print("TOOL: SELECT")
	
func _input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_DELETE:
			if is_instance_valid(selected_object_instance):
				print("deleted object:", selected_object_instance.name)
				placed_objects.erase(selected_object_instance)
				selected_object_instance.queue_free()
				selected_object_instance = null
			else:
				delete_selection()
			
		elif event.keycode == KEY_ESCAPE:
			selected_cells.clear()
			selection_highlight.clear_selection()
			selected_object_instance = null
			is_moving_object = false
			
		elif event.ctrl_pressed and event.keycode == KEY_C:
			copy_selection()
			
		elif event.ctrl_pressed and event.keycode == KEY_V:
			paste_selection()
			
		elif event.ctrl_pressed and event.keycode == KEY_Z:
			undo()
			
		elif event.ctrl_pressed and event.keycode == KEY_Y:
			redo()
func delete_selection():
	save_undo_state()
	for cell in selected_cells:
		tile_map.erase_cell(0, cell)
		
	for obj in selected_objects:
		if is_instance_valid(obj):
			placed_objects.erase(obj)
			obj.queue_free()
			
	selected_cells.clear()
	selected_objects.clear()
	selection_highlight.clear_selection()
	
func copy_selection():
	if selected_cells.is_empty():
		return
	clipboard.clear()
	
	for cell in selected_cells:
		var source_id = tile_map.get_cell_source_id(0, cell)
		var atlas_coords = tile_map.get_cell_atlas_coords(0, cell)
		var alternative = tile_map.get_cell_alternative_tile(0, cell)
		
		clipboard.append({"offset": cell - selected_cells[0], "source_id": source_id, "atlas_coords": atlas_coords, "alternative": alternative})
		
func paste_selection():
	if clipboard.is_empty():
		return
		
	save_undo_state()
	var mouse_position = tile_map.to_local(get_global_mouse_position())
	var target_cell = tile_map.local_to_map(mouse_position)
	
	selected_cells.clear()
	
	for tile in clipboard:
		var cell = target_cell + tile["offset"]
		tile_map.set_cell(0, cell, tile["source_id"], tile["atlas_coords"], tile["alternative"])
		selected_cells.append(cell)
		
	selection_highlight.set_selected_cells(selected_cells)
func select_object_at_mouse() -> bool:
	var query = PhysicsPointQueryParameters2D.new()
	query.position = get_global_mouse_position()
	query.collision_mask = 0xFFFFFFFF
	query.collide_with_areas = true
	query.collide_with_bodies = true
	
	var results = get_world_2d().direct_space_state.intersect_point(query, 64)
	
	for result in results:
		var collider = result["collider"]
		var current = collider
		
		while current != null:
			if current.is_in_group("editor_objects"):
				if selected_objects.has(current):
					begin_move()
				else:
					selected_object_instance = current
					object_move_offset = get_global_mouse_position() - current.global_position
					is_moving_object = true
				
				selected_cells.clear()
				selection_highlight.clear_selection()
				
				print("selected objects: ", current.name)
				return true
				
			current = current.get_parent()
			
	return false
func save_undo_state():
	var snapshot = {}
	
	for cell in tile_map.get_used_cells(0):
		snapshot[cell] = {
			"source_id": tile_map.get_cell_source_id(0, cell),
			"atlas_coords": tile_map.get_cell_atlas_coords(0, cell),
			"alternative": tile_map.get_cell_alternative_tile(0, cell)
		}
	undo_stack.append(snapshot)
	redo_stack.clear()
	
func restore_state(snapshot: Dictionary):
	for cell in tile_map.get_used_cells(0):
		tile_map.erase_cell(0, cell)
		
	for cell in snapshot:
		var tile = snapshot[cell]
		tile_map.set_cell(0, cell, tile["source_id"], tile["atlas_coords"], tile["alternative"])
	
	selected_cells.clear()
	selection_highlight.clear_selection() 
func undo():
	if undo_stack.is_empty():
		return
		
	var current_state = {}
	for cell in tile_map.get_used_cells(0):
		current_state[cell] = {"source_id": tile_map.get_cell_source_id(0, cell), "atlas_coords": tile_map.get_cell_atlas_coords(0, cell), "alternative": tile_map.get_cell_alternative_tile(0, cell)}
		
	redo_stack.append(current_state)
		
	var previous_state = undo_stack.pop_back()
	restore_state(previous_state)
		
func redo():
	if redo_stack.is_empty():
		return
		
	var current_state = {}
	for cell in tile_map.get_used_cells(0):
		current_state[cell] = {
			"source_id": tile_map.get_cell_source_id(0, cell),
			"atlas_coords": tile_map.get_cell_atlas_coords(0, cell),
			"alternative": tile_map.get_cell_alternative_tile(0, cell)
		}
		
	undo_stack.append(current_state)
	var next_state = redo_stack.pop_back()
	restore_state(next_state)
func save_level():
	var level_data = {
	"tiles": [],
	"objects": [],
	"spawn": {"x": spawn_point.position.x, "y": spawn_point.position.y}
}

	for cell in tile_map.get_used_cells(0): 
		level_data["tiles"].append({
			"x": cell.x,
			"y": cell.y,
			"source_id": tile_map.get_cell_source_id(0, cell),
			"atlas_x": tile_map.get_cell_atlas_coords(0, cell).x,
			"atlas_y": tile_map.get_cell_atlas_coords(0, cell).y,
			"alternative": tile_map.get_cell_alternative_tile(0, cell)
		})
		
	var file = FileAccess.open("user://level_1.json", FileAccess.WRITE)
	
	for obj in placed_objects:
		if is_instance_valid(obj):
			level_data["objects"].append({
				"path": obj.get_meta("scene_path"),
				"x": obj.global_position.x,
				"y": obj.global_position.y
			})
	if file == null:
		print("save failed :<")
		return
		
	file.store_string(JSON.stringify(level_data))
	print("level saved :>")
	
func load_level():
	if not FileAccess.file_exists("user://level_1.json"):
		print("no save dlevel founddd :<")
		return
		
	var file = FileAccess.open("user://level_1.json", FileAccess.READ)
	var level_data = JSON.parse_string(file.get_as_text())
	if typeof(level_data) != TYPE_DICTIONARY:
		print("inavlidddd its invaliddd")
		return
		
	if not level_data.has("tiles"):
		print("invalid level DATA gng")
		return
	
	save_undo_state()
	for cell in tile_map.get_used_cells(0):
		tile_map.erase_cell(0, cell)
		
	for tile in level_data["tiles"]:
		var cell = Vector2i(tile['x'], tile["y"])
		var atlas_coords = Vector2i(tile["atlas_x"], tile["atlas_y"])
		
		tile_map.set_cell(0, cell, tile["source_id"], atlas_coords, tile["alternative"])
		
	if level_data.has("spawn"):
		spawn_point.position = Vector2(level_data["spawn"]["x"], level_data["spawn"]["y"])
		
	if level_data.has("objects"):
		load_objects(level_data["objects"])
	selected_cells.clear()
	selection_highlight.clear_selection()
	
	print("level got loaded YTIPPIE YTIPAYAY AYAYYYYY")
func load_objects(objects: Array):
	for obj in placed_objects:
		if is_instance_valid(obj):
			obj.queue_free()
			
	placed_objects.clear()
	selected_object_instance = null
	is_moving_object = false
	
	for obj_data in objects:
		var scene = load(obj_data["path"])
		if scene == null:
			continue
			
		var instance = scene.instantiate()
		if not instance is Node2D:
			instance.queue_free()
			continue
			
		$World.add_child(instance)
		instance.add_to_group("editor_objects")
		instance.global_position = Vector2(obj_data["x"], obj_data["y"])
		instance.set_meta("scene_path", obj_data["path"])
		placed_objects.append(instance)
func update_spawn_position():
	var mouse_position = tile_map.to_local(get_global_mouse_position())
	var cell = tile_map.local_to_map(mouse_position)
	spawn_point.position = tile_map.map_to_local(cell)
	
func refresh_object_browser():
	print("REFRESH called")
	print("registry size:", object_registry.size())
	print("category: ", category_filter.selected)
	object_results.clear()
	filter_objects.clear()
	
	var search = object_search.text.to_lower()
	var category = category_filter.get_item_text(category_filter.selected)
	print("CATEGORY NAME: ", category)
	
	for obj in object_registry:
		if category != "All" and obj["category"] != category:
			continue
			
		if not obj["name"].to_lower().contains(search):
			continue
			
		filter_objects.append(obj)
		object_results.add_item(obj["name"])
		
		print("results:", filter_objects.size())
		
		print("result count: ", filter_objects.size())
func _on_object_search_changed(_text: String):
	refresh_object_browser()
	
func _on_category_selected(_index: int):
	refresh_object_browser()
	
func _on_object_selected(index: int):
	var obj = filter_objects[index]
	
	if obj.has("source_id"):
		selected_source_id = obj["source_id"]
		selected_atlas_cords = obj["atlas_coords"]
		
		current_tool = "paint"
		
		print("selected tile: ", selected_source_id, " | ", selected_atlas_cords)
		return
		
	#object selection or smth hmph!
	for existing in added_objects:
		if existing["name"] == obj["name"]:
			return
			
	added_objects.append(obj)
	object_palette.add_item(obj["name"])
	
	print("added to palette: ", obj["name"])

func _on_save_button_pressed():
	save_level()


func _on_load_button_pressed():
	load_level()
	


func _on_play_button_pressed():
	save_level()
	get_tree().change_scene_to_file("res://assets/scenes/areas/testing_area_for_testing_stuff.tscn")


func _on_spawn_button_pressed():
	placing_spawn = true
	current_tool = "spawn"
	print("tool is spawn")
