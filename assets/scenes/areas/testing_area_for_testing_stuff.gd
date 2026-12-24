extends Node2D

func _ready() -> void:
	load_editor_level()

func _on_throw_switch_activated():
	$Door.queue_free
	
func load_editor_level():
	print("gameplay tilemap; ", $TileMap.get_path())
	print("cac:", $TileMap.get_used_cells(0).size())
	var file = FileAccess.open("user://level_1.json", FileAccess.READ)
	
	if file == null:
		return
		
	var data = JSON.parse_string(file.get_as_text())
	print("TILES IN SAVE: ", data["tiles"].size())
	if data == null:
		return
		
	for layer in range($TileMap.get_layers_count()):
		for cell in $TileMap.get_used_cells(layer):
			$TileMap.erase_cell(layer, cell)
		
	for tile in data["tiles"]:
		var cell = Vector2i(tile["x"], tile["y"])
		var source_id = tile["source_id"]
		var atlas_cords = Vector2i(tile["atlas_x"], tile["atlas_y"])
		var alternative = tile["alternative"]
		
		$TileMap.set_cell(0, cell, source_id, atlas_cords, alternative)
		print("TILES LOADED: ", $TileMap.get_used_cells(0).size())
		
	if data.has("spawn"):
		$Character.position = Vector2(data["spawn"]["x"], data["spawn"]["y"])
