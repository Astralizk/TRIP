extends Area2D


var finished := false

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
	
	RunStats.final_score = player.style_score
	RunStats.final_time = RunStats.run_time
	RunStats.final_deaths = RunStats.deaths
	RunStats.final_rank = player.current_rank
	RunStats.final_rank_title = player.rank_name.text
	
	get_tree().change_scene_to_file("res://level_results.tscn")
