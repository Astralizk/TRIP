extends Button

@export var hover_color := Color("aba5e0")
@export var normal_color := Color("EEEE")

var original_position: Vector2
var tween: Tween

func _ready() -> void:
	original_position = position
	add_theme_color_override("font_color", normal_color)
	add_theme_color_override("font_hover_color", hover_color)
	mouse_entered.connect(animate_hover)
	mouse_exited.connect(animate_unhover)
	
func animate_hover() -> void:
	if tween:
		tween.kill()
		
	tween = create_tween()
	tween.set_parallel(true)
	
	tween.tween_property(self, "scale", Vector2(1.015, 1.015), 0.1)
	
func animate_unhover() -> void:
	if tween:
		tween.kill()
		
	tween = create_tween()
	tween.set_parallel(true)
	
	tween.tween_property(self, "scale", Vector2.ONE, 0.1)
	
