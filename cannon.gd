extends Area2D
@onready var fire_sound: AudioStreamPlayer2D = $FireSound

@export var distance_multiplier := 1.0
func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		var distance = absf(body.velocity.x) * distance_multiplier * absf(body.velocity.y + 1) / 1.2
		var direction = Vector2.RIGHT.rotated(global_rotation)
		body.start_canon_launch(direction, distance)
		
	fire_sound.play()
