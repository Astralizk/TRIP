
extends Node2D

@onready var tile_selector = $UI/TilePalette/VBoxContainer/TileSelector
@onready var tile_map = $World/TileMap

var selected_source_id := -1
var selected_atlas_cords := Vector2i(-1, -1)

func _ready():
	print("EDITOR STARTED")

	print("TileMap: ", tile_map)
	print("TileSelector: ", tile_selector)

	var tile_set = tile_map.tile_set

	if tile_set == null:
		print("NO TILESET ASSIGNED!")
		return

	print("TILESET FOUND!")

	tile_selector.clear()

	for i in range(tile_set.get_source_count()):
		var source_id = tile_set.get_source_id(i)
		var source = tile_set.get_source(source_id)

		if source is TileSetAtlasSource:
			print("ATLAS FOUND: ", source_id)

			for tile_index in range(source.get_tiles_count()):
				var atlas_coords = source.get_tile_id(tile_index)

				var item_name = "Source %s | Tile %s" % [
					source_id,
					atlas_coords
				]

				tile_selector.add_item(item_name)

				print("ADDED: ", item_name)
	print("FINISHED LOADING TILES!")


func _on_tile_selector_item_selected(index: int) -> void:
	print("ITEM SELECTED! INDEX: ", index) 
	var tile_set = tile_map.tile_set
	var current_index := 0
	
	for i in range(tile_set.get_source_count()):
		var source_id = tile_set.get_source_id(i)
		var source = tile_set.get_source(source_id)
		
		if source is TileSetAtlasSource:
			for tile_index in range(source.get_tiles_count()):
				print("CHECKING INDEX: ", current_index)
				if current_index == index:
					print("MATCH FOUND!")
					selected_source_id = source_id
					selected_atlas_cords = source.get_tile_id(tile_index)
					
					print("slected source:", selected_source_id)
					print("selected_title: ", selected_atlas_cords)
					return
			
				current_index += 1
