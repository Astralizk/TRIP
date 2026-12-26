
extends CanvasLayer

@onready var camera: Camera2D = get_viewport().get_camera_2d()

@export var sky_speed := 0.0
@export var clouds_speed := 0.05
@export var distant_speed := 0.15
@export var foreground_speed := 0.3

var previous_camera_position: Vector2
var layer_offsets := {}

func _ready():
	if camera == null:
		push_error("No active Camera2D found!")
		return

	previous_camera_position = camera.global_position

	layer_offsets = {
		$Sky1: 0.0,
		$Sky2: 0.0,
		$Cloud1: 0.0,
		$Cloud2: 0.0
	}


func _process(_delta):
	if camera == null:
		return

	var movement = camera.global_position - previous_camera_position

	scroll_layer($Sky1, movement.x, sky_speed)
	scroll_layer($Sky2, movement.x, clouds_speed)
	scroll_layer($Cloud1, movement.x, distant_speed)
	scroll_layer($Cloud2, movement.x, foreground_speed)

	previous_camera_position = camera.global_position


func scroll_layer(layer: TextureRect, movement: float, speed: float):
	var texture_width = layer.texture.get_width() * layer.scale.x

	if texture_width <= 0:
		return

	layer_offsets[layer] = fposmod(
		layer_offsets[layer] - movement * speed,
		texture_width
	)

	layer.position.x = -layer_offsets[layer]
