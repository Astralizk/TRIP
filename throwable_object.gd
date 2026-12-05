extends Area2D


var is_held := false
var is_thrown := false

var original_collision_layer: int
var original_collision_mask: int

func _ready():
	add_to_group("throwable_objects")
	original_collision_layer = collision_layer
	original_collision_mask = collision_mask
	
func set_held(value: bool):
	is_held = value
	
	if value:
		is_thrown = false
		collision_layer = 0
		collision_mask = 0
		monitoring = false
		monitorable = false
	else:
		collision_layer = original_collision_layer
		collision_mask = original_collision_mask
		monitoring = true
		monitorable = true
		
func on_thrown_hit(target: Object, hit_position: Vector2, direction: Vector2):
	global_position = hit_position
	set_held(false)
	is_thrown = true

	if target.has_method("on_hit_by_throwable"):
		target.on_hit_by_throwable(self, hit_position, direction)
