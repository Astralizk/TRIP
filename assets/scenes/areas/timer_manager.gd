extends Node


signal timer_expired
signal timer_update(time_left: float)

var active_timer := false
var active_id := ""
var time_left := 0.0
var last_warning_digit := 4
var bob_tween: Tween

@onready var timer_label: Label = $CanvasLayer/TimerLabel

func _ready():
	add_to_group("timer_manager")
	timer_label.position = Vector2(30, 30)
	timer_label.add_theme_font_size_override("font_size", 32)
	timer_label.add_theme_color_override("font_color", Color.WHITE)
	timer_label.hide()
	
func _process(delta):
	if not active_timer:
		return
		
		
	time_left -= delta
	timer_update.emit(time_left)
	
	timer_label.text = "%.1f" % maxf(time_left, 0.0)
	
	var digit := ceili(time_left)
	
	if digit <= 3 and digit >= 1 and digit < last_warning_digit:
		last_warning_digit = digit
		timer_label.add_theme_color_override("font_color", Color.RED)
		bob_timer_label()
	
	if time_left <= 0.0:
		active_timer = false
		active_id = ""
		timer_label.hide()
		timer_expired.emit()
		
func start_timer(id: String, duration: float) -> bool:
	if active_timer:
		return false
		
	active_timer = true
	active_id = id
	time_left = duration
	
	timer_label.scale = Vector2.ONE
	timer_label.add_theme_color_override("font_color", Color.WHITE)
	
	
	timer_label.show()
	timer_label.text = "%.1f" % time_left
	return true
	
func cancel_timer(id: String) -> bool:
	if not active_timer:
		return false
		
	if active_id != id:
		return false
	active_timer = false
	active_id = ""
	time_left = 0.0
	timer_label.scale = Vector2.ONE
	timer_label.add_theme_color_override("font_color", Color.WHITE)
	timer_label.hide()
	
	return true
	
func bob_timer_label():
	if bob_tween and bob_tween.is_running():
		bob_tween.kill()
		
	timer_label.scale = Vector2.ONE
	
	bob_tween = create_tween()
	bob_tween.tween_property(timer_label, "scale", Vector2(1.25, 1.25), 0.08)
	bob_tween.tween_property(timer_label, "scale", Vector2.ONE, 0.12)
