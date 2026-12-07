extends Node2D


@onready var anim = $AnimatedSprite2D

func _ready():
	anim.play("default")
	await anim.animation_finished
	queue_free()
