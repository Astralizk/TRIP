extends Node2D


@onready var animation = $AnimatedSprite2D

func _ready():
	animation.animation_finished.connect(_on_animation_finished)
	
func _on_animation_finished():
	queue_free()
