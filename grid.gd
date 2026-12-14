extends Node2D


@export var grid_size := 64
@export var grid_extent := 5000

func _draw():
	var minor_color = Color(0.35, 0.35, 0.35, 0.25)
	var major_color = Color(0.45, 0.45, 0.45, 0.4)
	
	for x in range(-grid_extent, grid_extent - 1, grid_size):
		var major = x % (grid_size * 5) == 0
		var color = major_color if major else minor_color
		draw_line(
			Vector2(x, -grid_extent),
			Vector2(x, grid_extent),
			color,
			1.0
		)
		
	for y in range(-grid_extent, grid_extent + 1, grid_size):
		var major = y % (grid_size * 5) == 0
		var color = major_color if major else minor_color
		draw_line( Vector2(-grid_extent,  y), Vector2(grid_extent, y), color, 1.0)
