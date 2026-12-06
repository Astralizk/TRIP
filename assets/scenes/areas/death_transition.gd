extends CanvasLayer


@onready var wipe: Polygon2D = $Wipe

var transitioning := false

func _ready():
	wipe.color = Color.BLACK
	wipe.polygon = PackedVector2Array()
	wipe.hide()
	
func play_death_transition():
	if transitioning:
		return
		
	transitioning = true
	
	var screen = get_viewport().get_visible_rect().size
	var diagonal = maxf(screen.x, screen.y) * 2.0
	
	wipe.polygon = PackedVector2Array([
		Vector2(-diagonal, -diagonal),
		Vector2(-diagonal + screen.x * 1.5, -diagonal),
		Vector2(-diagonal + screen.x * 0.5, diagonal),
		Vector2(-diagonal - screen.x, diagonal)
	])
	wipe.show()
	
	var tween = create_tween()
	tween.tween_property(wipe, "position:x", screen.x + diagonal, 0.35)
	await tween.finished
	
	get_tree().reload_current_scene()
