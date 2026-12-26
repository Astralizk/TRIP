
extends CanvasLayer

@onready var camera: Camera2D = get_viewport().get_camera_2d()

@export var sky_speed := 0.0
@export var clouds_speed := 0.05
@export var distant_speed := 0.15
@export var foreground_speed := 0.3

const TEXTURE_WIDTH := 576.0

var previous_camera_position: Vector2
var offsets := [0.0, 0.0, 0.0, 0.0]
var layers := []

func _ready():
	if camera == null:
		push_error("No active Camera2D found!")
		return

	layers = [
		[$Sky1, $Sky1_Copy, $Sky1_Copy2],
		[$Sky2, $Sky2_Copy, $Sky2_Copy2],
		[$Cloud1, $Cloud1_Copy, $Cloud1_Copy2],
		[$Cloud2, $Cloud2_Copy, $Cloud2_Copy2]
	]

	previous_camera_position = camera.global_position

	for pair in layers:
		for i in range(3):
			pair[i].size = Vector2(TEXTURE_WIDTH, 324)
			pair[i].position = Vector2(i * TEXTURE_WIDTH, 0)

func _process(_delta):
	if camera == null:
		return

	var movement = camera.global_position - previous_camera_position

	var speeds = [
		sky_speed,
		clouds_speed,
		distant_speed,
		foreground_speed
	]

	for i in range(4):
		offsets[i] += movement.x * speeds[i]

		var x = -fposmod(offsets[i], TEXTURE_WIDTH)

		for j in range(3):
			layers[i][j].position.x = x + j * TEXTURE_WIDTH

	previous_camera_position = camera.global_position
