extends Node


var run_time: float = 0.0
var timer_started: bool = false
var deaths: int = 0
var next_level_path := ""

var final_score: int = 0
var final_time: float = 0.0
var final_deaths: int = 0

var final_style_bonus: int = 0
var final_time_bonus: int = 0
var final_death_penalty: int = 0

var final_rank: String = ""
var final_rank_title: String = ""

func _process(delta: float) -> void:
	if timer_started:
		run_time += delta
		
func start_timer() -> void:
	if not timer_started: 
		timer_started = true
func record_death() -> void:
	deaths += 1
	
func reset_run() -> void: 
	run_time = 0.0 
	timer_started = false
	deaths = 0
