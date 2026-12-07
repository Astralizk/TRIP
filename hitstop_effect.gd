extends CanvasLayer


@export var hitstop_duration := 0.25
@export var hitstop_time_scale := 0.0
@export var flash_opacity := 0.12
@export var flash_fade_time := 0.12

@onready var flash: ColorRect = $Flash

var hitstop_active := false
var flash_tween: Tween

func _ready() -> void:
	flash.color = Color(1, 1, 1, 0)
	
func play_trip_hitstop() -> void:
	if hitstop_active:
		return
		
	hitstop_active = true
	
	if flash_tween and flash_tween.is_running():
		flash_tween.kill()
	flash.color = Color(1,1,1, flash_opacity)
	
	Engine.time_scale = hitstop_time_scale
	
	await get_tree().create_timer(hitstop_duration, true, false, true).timeout
	
	Engine.time_scale = 1.0
	hitstop_active = false
	
	flash_tween = create_tween()
	flash_tween.tween_property(
		flash,
		"color:a",
		0.0,
		flash_fade_time
	)
