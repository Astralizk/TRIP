extends Control

func _on_play_button_pressed():
	get_tree().change_scene_to_file("res://assets/scenes/areas/testing_area_for_testing_stuff.tscn") 



func _on_editor_button_pressed():
	get_tree().change_scene_to_file("res://level_editor.tscn")
	


func _on_quit_button_pressed():
	get_tree().quit()
