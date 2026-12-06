extends Area2D


@export var timer_id := "challenge_1"

@onready var sprite: Sprite2D = $Sprite2D

var activated := false

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if activated or not body.is_in_group("player"):
		return
		
	var manager = get_tree().get_first_node_in_group("timer_manager")
	
	if manager == null:
		return
		
	if manager.cancel_timer(timer_id):
		activated = true
		sprite.hide()
		monitoring = false
	
