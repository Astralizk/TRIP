extends Sprite2D

func setup(texture: Texture2D, frame: int, flip_h: bool, player_scale: Vector2):
	texture = texture
	self.texture = texture
	self.flip_h = flip_h
	self.scale = player_scale
	modulate = Color(0.3, 0.9, 1.0, 0.55)
	
	var tween = create_tween()
	tween.tween_property(self, "modulte:a", 0.0, 0.2)
	tween.tween_callback(queue_free)
