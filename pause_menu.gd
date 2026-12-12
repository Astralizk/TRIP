extends CanvasLayer

@export_file("*.tscn") var main_menu_path: String

@onready var background = $Background
@onready var resume_button = $Background/Menu/Panel/PauseContent/ResumeButton
@onready var restart_button = $Background/Menu/Panel/PauseContent/RestartButton
@onready var settings_button = $Background/Menu/Panel/PauseContent/SettingsButton
@onready var main_menu_button = $Background/Menu/Panel/PauseContent/MainMenuButton
@onready var quit_button = $Background/Menu/Panel/PauseContent/QuitButton
@onready var pause_content = $Background/Menu/Panel/PauseContent 
@onready var settings_content = $Background/Menu/Panel/SettingsContent
@onready var back_button = $Background/Menu/Panel/SettingsContent/BackButton

@onready var audio_content = $Background/Menu/Panel/SettingsContent/AudioContent

@onready var audio_button = $Background/Menu/Panel/SettingsContent/AudioButton
@onready var audio_back_button = $Background/Menu/Panel/SettingsContent/AudioContent/BackButton

@onready var master_slider = $Background/Menu/Panel/SettingsContent/AudioContent/MasterSlider
@onready var music_slider = $Background/Menu/Panel/SettingsContent/AudioContent/MusicSlider
@onready var sfx_slider = $Background/Menu/Panel/SettingsContent/AudioContent/SFXSlider

var paused := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	background.hide()
	
	settings_content.hide()
	audio_content.hide()
	
	settings_button.pressed.connect(open_settings)
	back_button.pressed.connect(close_settings)
	audio_button.pressed.connect(open_audio)
	audio_back_button.pressed.connect(close_audio)
	
	resume_button.pressed.connect(resume_game)
	restart_button.pressed.connect(restart_level)
	main_menu_button.pressed.connect(go_to_main_menu)
	quit_button.pressed.connect(quit_game)
	
	master_slider.value = 100
	music_slider.value = 100
	sfx_slider.value = 100
	
	master_slider.value_changed.connect(change_master_volume)
	music_slider.value_changed.connect(change_music_volume)
	sfx_slider.value_changed.connect(change_sfx_volume)

func open_settings() -> void:
	pause_content.hide()
	settings_content.show()
	
func close_settings() -> void:
	settings_content.hide()
	pause_content.show()
	
func open_audio() -> void:
	settings_content.hide()
	audio_content.show()
	
func close_audio() -> void:
	audio_content.hide()
	settings_content.show()
	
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
	
func go_to_main_menu() -> void:
	background.hide()
	get_tree().paused = false
	
	get_tree().change_scene_to_file(main_menu_path)
	
func quit_game() -> void:
	get_tree().paused = false
	get_tree().quit()
	
func change_master_volume(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(value / 100.0)
	)
	
func change_music_volume(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), linear_to_db(value/ 100.0))

func change_sfx_volume(value: float) -> void:
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), linear_to_db(value/ 100.0))
