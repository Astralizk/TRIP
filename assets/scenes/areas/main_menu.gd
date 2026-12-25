extends Control

var hover_tweens = {}

func _ready():
	await get_tree().process_frame
	
	setup_button_hover($MainContent/PlayButton, $MainContent/PlayButton/TextureRect2)
	setup_button_hover($MainContent/EditorButton, $MainContent/EditorButton/TextureRect)
	setup_button_hover($MainContent/QuitButton, $MainContent/QuitButton/TextureRect3)
	
func setup_button_hover(button: Control, visual: TextureRect):
	visual.pivot_offset = visual.size/2
	visual.mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	button.mouse_entered.connect(_animate_hover.bind(visual, true))
	button.mouse_exited.connect(_animate_hover.bind(visual, false))
	
func _animate_hover(visual: TextureRect, hovered: bool):
	if hover_tweens.has(visual):
		hover_tweens[visual].kill()
		
	var tween = create_tween()
	hover_tweens[visual] = tween
	
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)
	
	var target_scale = Vector2.ONE * (1.08 if hovered else 1.0)
	
	tween.tween_property(visual, "scale", target_scale, 0.1)
func _on_play_button_pressed():
	get_tree().change_scene_to_file("res://assets/scenes/areas/testing_area_for_testing_stuff.tscn") 



func _on_editor_button_pressed():
	get_tree().change_scene_to_file("res://level_editor.tscn")
	
func _on_quit_button_pressed():
	get_tree().quit()
