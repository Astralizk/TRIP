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

@onready var audio_content = $Background/Menu/Panel/AudioContent
@onready var video_content = $Background/Menu/Panel/VideoContent

@onready var audio_button = $Background/Menu/Panel/SettingsContent/AudioButton
@onready var audio_back_button = $Background/Menu/Panel/AudioContent/BackButton
@onready var video_button = $Background/Menu/Panel/SettingsContent/VideoButton
@onready var video_back_button = $Background/Menu/Panel/VideoContent/BackButton

@onready var master_slider = $Background/Menu/Panel/AudioContent/MasterSlider
@onready var music_slider = $Background/Menu/Panel/AudioContent/MusicSlider
@onready var sfx_slider = $Background/Menu/Panel/AudioContent/SFXSlider

@onready var display_option = $Background/Menu/Panel/VideoContent/DisplayMode/DisplayOption
@onready var resolution_option = $Background/Menu/Panel/VideoContent/Resolution/ResolutionButton
@onready var vsync_toggle = $Background/Menu/Panel/VideoContent/VSync/VSyncToggle

@onready var fps_toggle = $Background/Menu/Panel/VideoContent/FPSCoounter/FPSToggle
@onready var fps_display = $FPSDisplay

@onready var shake_toggle = $Background/Menu/Panel/VideoContent/ScreenShake/ShakeToggle

var paused := false
var fps_enabled := false
var screen_shake_enabled := true

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	background.hide()
	
	settings_content.hide()
	audio_content.hide()
	
	settings_button.pressed.connect(open_settings)
	back_button.pressed.connect(close_settings)
	audio_button.pressed.connect(open_audio)
	audio_back_button.pressed.connect(close_audio)
	video_content.hide()
	video_button.pressed.connect(open_video)
	video_back_button.pressed.connect(close_video)
	
	fps_display.hide()
	
	fps_toggle.button_pressed = false
	fps_toggle.toggled.connect(change_fps)
	
	shake_toggle.button_pressed = true
	shake_toggle.toggled.connect(change_screen_shake)
	
	
	display_option.add_item("Windowed")
	display_option.add_item("Fullscreen")
	display_option.add_item("Borderless")
	resolution_option.add_item("1280 x 720")
	resolution_option.add_item("1600 x 900")
	resolution_option.add_item("1920 x 1080")
	
	resume_button.pressed.connect(resume_game)
	restart_button.pressed.connect(restart_level)
	main_menu_button.pressed.connect(go_to_main_menu)
	quit_button.pressed.connect(quit_game)
	
	resolution_option.item_selected.connect(change_resolution)
	resolution_option.select(2)
	display_option.item_selected.connect(change_display_mode)
	display_option.select(0)
	
	master_slider.value = 100
	music_slider.value = 100
	sfx_slider.value = 100
	
	vsync_toggle.button_pressed = true
	vsync_toggle.toggled.connect(change_vsync)
	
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
	
func open_video() -> void:
	settings_content.hide()
	audio_content.hide()
	video_content.show()
	
func close_video() -> void:
	video_content.hide()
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

func change_display_mode(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
			
		1:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
			
		2:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
			DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, true)
func change_resolution(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_size(Vector2i(1280, 720))
		1:
			DisplayServer.window_set_size(Vector2i(1600, 900))
		2:
			DisplayServer.window_set_size(Vector2i(1920, 1080))
			
func change_vsync(enabled: bool) -> void:
	if enabled:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
	else:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
		
func change_fps(enabled: bool) -> void:
	fps_enabled = enabled
	fps_display.visible = enabled
	
func change_screen_shake(enabled: bool) -> void:
	screen_shake_enabled = enabled

func _process(_delta: float) -> void:
	if fps_enabled:
		fps_display.text = "FPS: " + str(Engine.get_frames_per_second())
		
		
