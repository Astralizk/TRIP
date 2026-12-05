extends CharacterBody2D

@export var max_health := 10000.0

var health := 10000.0
var dead := false

@onready var health_label = $HealthLabel

func _ready():
	health = max_health
	update_health_label()
	
func take_damage(damage: float, knockback: Vector2):
	if dead:
		return
		
	health -= damage
	velocity = knockback

	update_health_label()

	if health <= 0:
		die()
	
func update_health_label():
	health_label.text = str(roundi(health)) + " HP"
	
func _physics_process(delta):
	if dead:
		return
		
	velocity.y += 1200.0 * delta
	move_and_slide()
	
func die():
	dead = true
	queue_free()
