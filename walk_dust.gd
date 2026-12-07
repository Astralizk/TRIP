extends Node2D

@onready var animation = $AnimatedSprite2D

func setup(stage: int, direction: float):
	if stage <= 3:
		animation.play("slow_dust")
	else:
		animation.play("fast_dust")
		
	animation.flip_h = direction < 0
	
func _ready():
	animation.animation_finished.connect(_on_animation_finished)
	
func _on_animation_finished():
	queue_free()
