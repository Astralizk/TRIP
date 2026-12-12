extends CanvasLayer

@export_file("*.tscn") var main_menu_path: String

@onready var background = $Background
@onready var resume_button = $Background/Menu/Panel/VBoxContainer/ResumeButton
@onready var restart_button = $Background/Menu/Panel/VBoxContainer/RestartButton
@onready var settings_button = $Background/Menu/Panel/VBoxContainer/SettingsButton
@onready var main_menu_button = $Background/Menu/Panel/VBoxContainer/MainMenuButton
@onready var quit_button = $Background/Menu/Panel/VBoxContainer/QuitButton

var paused := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	background.hide()
	
	resume_button.pressed.connect(resume_game)
	restart_button.pressed.connect(restart_level)
	settings_button.pressed.connect(open_settings)
	main_menu_button.pressed.connect(go_to_main_menu)
	quit_button.pressed.connect(quit_game)
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()
		get_viewport().set_input_as_handled()
		
func toggle_pause() -> void:
	if paused:
		resume_game()
	else:
		pause_game()
		
func pause_game() -> void:
	paused = true
	background.show()
	get_tree().paused = true
	resume_button.grab_focus()
	
func resume_game() -> void:
	paused = false
	get_tree().paused = false
	background.hide()
	
func restart_level() -> void:
	background.hide()
	get_tree().paused = false
	get_tree().reload_current_scene()
func open_settings() -> void:
	print("not made rn")
	
func go_to_main_menu() -> void:
	background.hide()
	get_tree().paused = false
	
	get_tree().change_scene_to_file(main_menu_path)
	
func quit_game() -> void:
	get_tree().paused = false
	get_tree().quit()
