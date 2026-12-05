extends Area2D

signal activated
var is_activated := false
func _ready():
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)
	
	
func _on_body_entered(body):
	if body.is_in_group('throwable_objects') and body.is_thrown:
		activate()
		
func _on_area_entered(area):
	if area.is_in_group("throwable_objects") and area.is_thrown:
		activate()
		
func activate():
	if is_activated:
		return
		
	is_activated = true
	activated.emit()
