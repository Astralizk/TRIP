extends Area2D

func _on_body_entered(body):
	if body.has_method("refill_dash"):
		body.refill_dash()
		queue_free()
