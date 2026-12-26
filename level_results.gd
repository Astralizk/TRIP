
extends Control

@onready var background: TextureRect = $Background

@onready var final_score_label: Label = $ResultsUI/FinalScore
@onready var time_label: Label = $ResultsUI/Time
@onready var deaths_label: Label = $ResultsUI/Deaths

@onready var style_bonus_label: Label = $ResultsUI/StyleBonus
@onready var time_bonus_label: Label = $ResultsUI/TimeBonus
@onready var death_penalty_label: Label = $ResultsUI/DeathPenalty

@onready var rank_stomp: AudioStreamPlayer2D = $RankStomp
@onready var numbers_up: AudioStreamPlayer2D = $GoingUpNumber
@onready var rank_tiny: AudioStreamPlayer2D = $RankTinyStomp

@onready var rank_letter: Label = $ResultsUI/RankLetter
@onready var rank_name: Label = $ResultsUI/RankName

@onready var flash: ColorRect = $Flash

var results_ready := false
var transitioning := false


func _ready() -> void:
	background.modulate.a = 0.0

	flash.color = Color.WHITE
	flash.modulate.a = 0.0

	for label in [
		final_score_label,
		time_label,
		deaths_label,
		style_bonus_label,
		time_bonus_label,
		death_penalty_label,
		rank_letter,
		rank_name
	]:
		label.modulate.a = 0.0

	rank_letter.pivot_offset = rank_letter.size / 2
	rank_name.pivot_offset = rank_name.size / 2

	show_results(
		RunStats.final_score,
		RunStats.final_time,
		RunStats.final_deaths,
		RunStats.final_style_bonus,
		RunStats.final_time_bonus,
		RunStats.final_death_penalty,
		RunStats.final_rank,
		RunStats.final_rank_title
	)


func _input(event: InputEvent) -> void:
	if not results_ready or transitioning:
		return

	if event is InputEventKey and event.pressed and not event.echo:
		continue_to_next_level()

	elif event is InputEventMouseButton and event.pressed:
		continue_to_next_level()


func continue_to_next_level() -> void:
	if transitioning:
		return

	if RunStats.next_level_path.is_empty():
		print("error: no next level")
		return

	transitioning = true

	var error := get_tree().change_scene_to_file(RunStats.next_level_path)

	if error != OK:
		transitioning = false
		print("ERR loading level: ", error)


func show_results(
	final_score: int,
	completion_time: float,
	deaths: int,
	style_bonus: int,
	time_bonus: int,
	death_penalty: int,
	rank: String,
	rank_title: String
) -> void:

	final_score_label.text = "0"
	time_label.text = format_time(completion_time)
	deaths_label.text = str(deaths)

	style_bonus_label.text = "+" + str(style_bonus)
	time_bonus_label.text = "+" + str(time_bonus)
	death_penalty_label.text = "-" + str(death_penalty)

	rank_letter.text = rank
	rank_name.text = rank_title

	await play_reveal(final_score)


func format_time(seconds: float) -> String:
	var minutes := int(seconds) / 60
	var remaining := fmod(seconds, 60.0)

	return "%02d:%05.2f" % [minutes, remaining]


func play_reveal(final_score: int) -> void:

	var bg_tween := create_tween()
	bg_tween.tween_property(background, "modulate:a", 1.0, 0.12)

	var flash_tween := create_tween()
	flash_tween.tween_property(flash, "modulate:a", 0.65, 0.035)
	flash_tween.tween_property(flash, "modulate:a", 0.0, 0.12)

	await get_tree().create_timer(0.16).timeout

	await reveal_label(final_score_label)

	var score_tween := create_tween()
	score_tween.tween_method(
		func(value: float):
			final_score_label.text = str(roundi(value)),
		0.0,
		float(final_score),
		0.55
	)

	numbers_up.play()

	await score_tween.finished
	numbers_up.stop()

	await get_tree().create_timer(0.12).timeout
	await reveal_label(time_label)

	await get_tree().create_timer(0.10).timeout
	await reveal_label(deaths_label)

	await get_tree().create_timer(0.18).timeout

	await reveal_label(style_bonus_label)
	await reveal_label(time_bonus_label)
	await reveal_label(death_penalty_label)

	await get_tree().create_timer(0.25).timeout

	rank_letter.modulate.a = 1.0
	rank_letter.scale = Vector2(0.35, 0.35)

	var rank_flash := create_tween()
	rank_flash.tween_property(flash, "modulate:a", 0.85, 0.035)
	rank_flash.tween_property(flash, "modulate:a", 0.0, 0.16)

	var rank_tween := create_tween()
	rank_tween.set_trans(Tween.TRANS_BACK)
	rank_tween.set_ease(Tween.EASE_OUT)

	rank_tween.tween_property(rank_letter, "scale", Vector2(1.18, 1.18), 0.17)
	rank_tween.tween_property(rank_letter, "scale", Vector2.ONE, 0.12)

	rank_stomp.play()

	await rank_tween.finished
	await reveal_label(rank_name)

	results_ready = true
	print("results r ready...")


func reveal_label(label: Label) -> void:
	var original_position := label.position

	label.modulate.a = 0.0
	label.position = original_position + Vector2(0, 10)
	label.scale = Vector2(0.9, 0.9)

	rank_tiny.play()

	var tween := create_tween()
	tween.set_parallel(true)
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)

	tween.tween_property(label, "modulate:a", 1.0, 0.13)
	tween.tween_property(label, "position", original_position, 0.16)
	tween.tween_property(label, "scale", Vector2.ONE, 0.16)

	await tween.finished
