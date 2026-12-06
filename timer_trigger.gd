extends Area2D

@export var timer_id := "challenge_1"
@export var duration := 8.0

@onready var sprite: Sprite2D = $Sprite2D

var activated := false 

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	print("SOMETHING ENTERED:", body.name)
	if activated:
		print("ALREADT ACTIVATED")
		return
		
	if not body.is_in_group("player"):
		print("not palyer group")
		return
		
	print ("player detected")
		
	var manager = get_tree().get_first_node_in_group("timer_manager")
	
	if manager == null:
		print("timer manager not found")
		return
	print("manager found")
		
	if manager.start_timer(timer_id, duration):
		print("timer started")
		activated = true
		sprite.hide()
		monitoring = false
	else:
		print("no timer start")
