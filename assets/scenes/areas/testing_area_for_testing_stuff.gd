extends Node2D


func _on_throw_switch_activated():
	$Door.queue_free() 
