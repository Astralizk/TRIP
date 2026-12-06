extends Area2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var aim_indicator: Sprite2D = $AimIndicator
@onready var fire_sound: AudioStreamPlayer2D = $FireSound
@export var aim_time := 0.5
@export var rotation_speed := 120.0
@export var launch_distance_multiplier := 1.0


var captured_player: CharacterBody2D = null
var aiming := false
var aim_timer := 0.0

func _ready():
	aim_indicator.visible = false
	sprite.play("normal")
func _process(delta: float) -> void:
	if not aiming:
		return
	var rotation_input := Input.get_axis("Left", "Right")
	rotation_degrees += rotation_input * rotation_speed * delta
	
	aim_timer += delta
	
	if aim_timer >= aim_time:
		fire_player()
		
func _on_body_entered(body: Node2D) -> void:
	if not body is CharacterBody2D:
		return
		
	if aiming:
		return
		
	sprite.play("player_in")
	aim_indicator.visible = true
	captured_player = body
	aiming = true
	aim_timer = 0.0
	
	captured_player.capture_in_cannon()
	
func fire_player() -> void:
	if captured_player == null:
		return
		
	var player := captured_player
	var direction := Vector2.RIGHT.rotated(global_rotation)
	
	var distance := absf(player.cannon_saved_velocity.x) * launch_distance_multiplier
	
	aiming = false
	aim_indicator.visible = false
	sprite.play("normal")
	captured_player = null
	fire_sound.play()
	
	player.start_canon_launch(direction, distance)
