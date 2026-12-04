extends Area2D

@export var launch_speed := 1400.0

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		var direction = Vector2.RIGHT.rotated(global_rotation)
		body.velocity = direction * launch_speed
