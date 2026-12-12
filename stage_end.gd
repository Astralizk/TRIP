extends Area2D


var finished := false

@export_group("final rank thresholds")

@export var t_rank_score := 50000
@export var ss_rank_score := 25000
@export var s_rank_score := 10000
@export var a_rank_score := 5000
@export var b_rank_score := 2000
@export var c_rank_score := 500

@export_group("time bonus setitngs")

@export var t_time := 45.0
@export var ss_time := 60.0
@export var s_time := 90.0
@export var a_time := 120.0
@export var b_time := 150.0
@export var c_time := 180.0

@export_group("time bonus rewards")

@export var t_bonus := 5000
@export var ss_bonus := 3500
@export var s_bonus := 2000
@export var a_bonus := 1000
@export var b_bonus := 500
@export var c_bonus := 250

@export_group("death penalty")

@export var penalty_per_death := 250

@export_group("results scene")
@export_file("*.tscn") var results_scene_path := "res://level_results.tscn"

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body: Node2D) -> void:
	if finished:
		return
		
	if not body.is_in_group("player"):
		return
		
	finished = true
	finish_stage(body)
	
func finish_stage(player: Node2D) -> void:
	RunStats.timer_started = false
	
	var style_bonus: int = player.style_score
	var completion_time: float = RunStats.run_time
	var deaths: int = RunStats.deaths
	var time_bonus: int = calculate_time_bonus(completion_time)
	var death_penalty: int = deaths * penalty_per_death
	var final_score: int = max(0, style_bonus + time_bonus - death_penalty)
	var final_rank_data := calculate_final_rank(final_score)
	
	RunStats.final_score = final_score
	RunStats.final_time = completion_time
	RunStats.final_deaths = deaths
	RunStats.final_style_bonus = style_bonus
	RunStats.final_time_bonus = time_bonus
	RunStats.final_death_penalty = death_penalty
	RunStats.final_rank = final_rank_data[0]
	RunStats.final_rank_title = final_rank_data[1]
	
	get_tree().change_scene_to_file(results_scene_path)
func calculate_final_rank(score: int) -> Array:
	if score >= t_rank_score:
		return ["T", "TRIPWIRE"]
	elif score >= ss_rank_score:
		return ["SS", "SUPREME"]
	elif score >= s_rank_score:
		return ["S", "SICK"]
	elif score >= a_rank_score:
		return ["A", "ADMIRAL"]
	elif score >= b_rank_score:
		return ["B", "BEGINNER"]
	elif score >= c_rank_score:
		return ["C", "CUCUMBER"]

	return ["D", "DESTRUCTIVE"]
func calculate_time_bonus(time: float) -> int:
	if time <= t_time:
		return t_bonus
	elif time <= ss_time:
		return ss_bonus
	elif time <= s_time:
		return s_bonus
	elif time <= a_time:
		return a_time
	elif time <= b_time:
		return b_time
	elif time <= c_time:
		return c_bonus
		
	return 0
