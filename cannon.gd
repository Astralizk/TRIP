extends Area2D

@export var distance_multiplier := 1.0

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		var distance = absf(body.velocity.x) * distance_multiplier
		var direction = Vector2.RIGHT.rotated(global_rotation)
		
		body.start_canon_launch(direction, distance)
