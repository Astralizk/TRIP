extends Node2D


func _ready() -> void:
	var size := randf_range(3.0, 7.0)
	$Polygon2D.polygon = PackedVector2Array([
		Vector2(-size, - size * 0.5),
		Vector2(size, 0)
		Vector2(-size * 0.5, size * 0.5)
	])
	
	$Polygon2D.color = [
		Color("#ffe34d"),
		Color("#ffbd32"),
		Color("#ffbd12")
	].pick_random()
