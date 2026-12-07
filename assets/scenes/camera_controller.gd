extends Camera2D

@export var max_speed_zoom := 0.88
@export var camera_zoom_speed := 2.5
@export var zoom_start_speed := 1700.0
@export var zoom_max_speed := 3000.0

@onready var player: CharacterBody2D = get_parent()

func _process(delta):
	var speed := absf(player.velocity.x)
	
	var speed_ratio := clampf((speed - zoom_start_speed) / (zoom_max_speed - zoom_start_speed), 0.0, 1.0)
	var target_zoom := lerpf(1.0, max_speed_zoom, speed_ratio)
	zoom = zoom.lerp(Vector2.ONE * target_zoom, clampf(delta * camera_zoom_speed, 0.0, 1.0))
