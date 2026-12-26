
extends CharacterBody2D

#Movement SetTungTungTungSahur
@export var acceleration := 1050.0
@export var air_acceleration := 650.0
@export var friction := 1600.0
@export var air_friction := 180.0
@export var max_speed := 1200.0
@export var jump_force := -350.0
@export var gravity := 1450.0
@export var coyote_time := 0.22
@export var void_death_y := 2000.0
@export var jump_buffer_time := 0.15
@export var slope_gravity_scale := 0.35
@export var slope_friction := 220.0
@export var slope_launch_boost := 1200.0
@export var bhop_window := 0.18
@export var bhop_min_speed := 300.0
@export var perfect_bhop_window := 0.06
@export var perfect_bhop_bonus := 1.18
@export var good_bhop_bonus := 1.08
@export var bhop_chain_bonus := 0.025
@export var bhop_max_chain := 5
@export var bhop_speed_cap := 1800.0
@export var wall_bounce_momentum_loss := 0.75
@export var wall_bounce_vertical_loss := 0.85
@export var rank_bar_fill_speed := 150.0
@export var style_multiplier_gain := 0.25
@export var style_multiplier_loss := 0.20
@export var style_multiplier_max := 3.0
@export var style_multiplier_min := 1.0
@export var cannon_travel_speed := 2400.0
@export var landing_dust_scene: PackedScene
@export var jump_dust_scene: PackedScene
@export var walk_dust_scene: PackedScene
@export var walk_dust_interval_slow := 0.15
@export var walk_dust_intervaL_fast := 0.10

#diving orb
@export var dive_start_speed := 100.0
@export var dive_max_speed := 1100.0
@export var dive_acceleration := 650.0
@export var dive_down_acceleration := 2600.0

@export var dive_horizontal_acceleration := 350.0
@export var dive_min_control := 0.15
@export var dive_control_speed := 3500.0
@export var dive_horizontal_drag := 100.0

@export var dive_bounce_base := 450.0
@export var dive_bounce_speed_bonus := 0.65
@export var dive_horizontal_nudge := 35.0
@export var dive_bounce_duration := 0.18
@export var dive_rocket_speed := 2200.0
@export var dive_rocket_cooldown := 0.5

#DoorDashing Settungs
@export var dash_speed := 1600.0
@export var recovery_dash_speed := 2600.0
@export var dash_min_drag := 28.0
@export var dash_max_drag := 420.0
@export var dash_bonus := 0.65
@export var dash_lock_time := 0.16
@export var wall_bounce_detection_distance := 65.0
@export var wall_bounce_force := 1400.0
@export var wall_bounce_horizontal_force := 350.0
@export var landing_squash_amount := 0.18
@export var landing_squash_recovery := 8.0
@export var jump_stretch_amount := 0.10
@export var jump_stretch_recovery := 10.0


#slingshot rebound
@export var rebound_min_speed := 900.0
@export var rebound_perfect_window := 0.06
@export var rebound_good_window := 0.15
@export var rebound_perfect_force := 850.0
@export var rebound_good_force := 600.0
@export var rebound_perfect_momentum := 0.92
@export var rebound_good_momentum := 0.82

#TRIP SETTINGS YO ITS THE GAMES NAME YOOOOO
@export var trip_speed_keep := 0.42
@export var trip_speed_3_time := 0.42
@export var trip_speed_4_time := 0.6
@export var trip_dash_speed := 3500.00
@export var trip_slide_speed := 2400.0
@export var trip_slide_duration := 0.65
@export var recovery_window := 0.8
@export var trip_speed_5_time := 0.7
@export var trip_dash_boost_time := 0.45
@export var boost_deceleration := 1800.00
@export var air_slide_gravity_multiplier := 2.8
@export var slide_friction := 140.0
@export var slide_acceleration := 300.0
@export var jump_hold_force := 1500.0
@export var max_jump_hold_time := 0.25
@export var speed_jump_bonus := 0.15
@export var minimum_trip_fall := 25.0
@export var minimum_trip_speed := 250.0
@export var dash_aim_time_scale := 0.4
@export var turn_acceleration := 2600.0
@export var air_turn_acceleration := 1100.0
@export var afterimage_min_speed := 900.0
@export var afterimage_interval := 0.075
@export var slide_particle_interval := 0.035
@export var slide_particle_min_speed := 500.0

#Yesdes
@onready var visual = $AnimatedSprite2D
@onready var camera = $Camera2D
@onready var collision = $CollisionShape2D
@onready var aim_pivot = $AimPivot
@onready var aim_arrow : Sprite2D = $AimPivot/AimArrow
@onready var attack_detector = $AttackDetector
@onready var style_hud = $HUD/StyleMeter
@onready var rank_image: Label = $HUD/StyleMeter/RankText
@onready var rank_name = $HUD/StyleMeter/RankName
@onready var multiplier_label = $HUD/StyleMeter/Multiplier
@onready var rank_progress = $HUD/StyleMeter/RankProgress
@onready var action_history = $HUD/StyleMeter/ActionHistory
@onready var pickup_range: Area2D = $PickupRange
@onready var hitstop_effect = get_node("HitstopEffect")
@onready var footstep_sound: AudioStreamPlayer2D = $FootstepSound
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound
@onready var land_sound: AudioStreamPlayer2D = $LandSound
@onready var dash_sound: AudioStreamPlayer2D = $DashSound
@onready var die_sound: AudioStreamPlayer2D = $DieSound
@onready var slide_sound: AudioStreamPlayer2D = $SlideSound
@onready var trip_slide_sound: AudioStreamPlayer2D = $TripSlideSound

#Wallclimbing and stuff
@export var wall_jump_force := 480.0
@export var wall_jump_horizontal_force := 650.0
@export var wall_climb_force := 700.0
@export var wall_climb_horizontal_force := 220.0
@export var wall_momentum_bonus := 0.45
@export var max_wall_climbs := 2
@export var wall_dash_vertical_force := 1100.0
@export var wall_dash_horizontal_force := 300.0
@export var footstep_interval_fast := 0.22
@export var footstep_interval_slow := 0.38


#combat based stuff
@export var dash_hit_damage := 20
@export var fallslide_damage := 45
@export var ram_stage_3_damage := 10
@export var ram_stage_4_damage := 20
@export var ram_stage_5_damage := 35

@export var dash_hit_bounce := 280.0
@export var fallslide_bounce_x := 700.0
@export var fallslide_bounce_y := 550.0
@export var ram_knockback := 450.0
@export var dash_pull_animation := "dash"
@export var dash_pull_stretch  := 1.04


#Vars

var style_action_uses: Dictionary = {}

var speed_stage := 1
var sliding := false
var tripping := false
var dead := false
var slinging := false
var aiming_dash := false
var dash_locked := false
var recovery_ready := false
var trip_sliding := false
var trip_slide_timer := 0.0
var trip_stage := 0
var boosted := false
var boost_timer := 0.0
var boost_direction := 0.0
var can_dash := true
var was_sliding := false
var was_reversing := false
var airborne := false
var airborne_start_y := 0.0
var fall_distance := 0.0
var coyote_timer := 0.0
var normal_visual_scale: Vector2
var jump_buffer_timer := 0.0
var was_on_slope := false
var last_slope_uphill := Vector2.ZERO
var slope_was_uphill := false
var bhop_timer := 0.0
var bhop_landing_time := 0.0
var bhop_chain := 0
var impact_slide_active := false
var impact_slide_dash_used := false
var afterimage_timer := 0.0
var afterimage_cooldown := 0.0
var afterimage_active := false
var afterimage_alpha := 0.55
var afterimage_was_airborne := false

var slingshot_rebound_available := false

var mouse_start := Vector2.ZERO
var dash_timer := 0.0
var trip_timer := 0.0
var recovery_timer := 0.0
var shake_time := 0.0
var shake_strength := 0.0
var dive_bouncing := false

var normal_height := 36.0
var slide_height := 22.0
var jump_hold_timer := 0.0
var jumping := false
var downward_dash_active := false

var wall_climb_count := 0
var wall_side := 0

var enemy_hit_cooldowns := {}

var jump_anim_timer := 0.0
var landing_anim_timer := 0.0
var landing_anim_active := false
var landing_impact := 0.0

var facing_sign := 1.0
var dash_pull_frozen := false
var dash_anim_state := ""
var dash_anim_timer := 0.0
var dash_visual_angle := 0.0
var special_anim_timer := 0.0
var special_anim_state := ""
var death_anim_finished := false
var just_rebounded := false
var displayed_rank_progress := 0.0
var cannon_launching := false
var dive_rocket_ready := true
var cannon_direction := Vector2.ZERO
var cannon_distance_remaining := 0.0
var cannon_saved_velocity := Vector2.ZERO
var walk_dust_timer := 0.0
var slide_particle_timer := 0.0
var wall_climb_dash_ready := false
var is_diving := false
var dive_vertical_speed := 0.0
var dive_bounce_timer := 0.0

var footstep_timer := 0.0
var visual_base_scale: Vector2


var held_object: Area2D = null

var cannon_captured := false


#STYLE SYSTEM
var style_score := 0
var style_multiplier := 1.0
var style_combo_timer := 0.0
var style_combo_duration := 2.5
var last_style_action := ""
var action_decay := [
	1.0,
	0.65,
	0.25,
	0.0]
var current_rank := ""
var recent_actions: Array[Dictionary] = []

#MAIN APPLEDROP (i like calling physics appledrop)

func _physics_process(delta):
	
	
	if not RunStats.timer_started:
		if Input.is_anything_pressed():
			RunStats.start_timer()
	if dead:
		return
		
	
	if Input.is_action_just_pressed("Jump"):
		jump_buffer_timer = jump_buffer_time
	else:
		jump_buffer_timer = maxf(jump_buffer_timer - delta, 0.0)
		
	if global_position.y > void_death_y:
		die()
		return
		

	dash_timer = maxf(0.0, dash_timer - delta)
	if afterimage_active:
		if afterimage_was_airborne and is_on_floor():
			afterimage_active = false
			afterimage_timer = 0.0
		else:
			if not is_on_floor():
				afterimage_was_airborne = true
			
			if velocity.length() < afterimage_min_speed:
				afterimage_active = false
				afterimage_timer = 0.0
			else:
				afterimage_timer -= delta
				if afterimage_timer <= 0.0:
					spawn_afterimage()
					afterimage_timer = afterimage_interval
				
	if bhop_timer > 0.0:
		bhop_timer = maxf(bhop_timer - delta, 0.0)
		bhop_landing_time += delta
		
		if bhop_timer <= 0.0:
			bhop_chain = 0

	if recovery_timer <= 0:
		if not tripping:
			recovery_ready = false
	#Gravity
	if not is_on_floor() and not tripping and not is_diving:
		var gravity_multiplier = 1.0
		
		if Input.is_action_pressed("Slide"):
			gravity_multiplier = air_slide_gravity_multiplier
			
		velocity.y += gravity * gravity_multiplier * delta
	#cannon. 
	if cannon_captured:
		velocity = Vector2.ZERO
		return
	if cannon_distance_remaining > 0.0:
		var step = minf(cannon_travel_speed * delta, cannon_distance_remaining)
		
		@warning_ignore("shadowed_variable")
		var collision = move_and_collide(cannon_direction * step)
		
		if collision:
			cannon_distance_remaining = 0.0
		else:
			cannon_distance_remaining -= step
			
		if cannon_distance_remaining <= 0.0:
			velocity = cannon_saved_velocity
		
		update_visuals(delta)
		update_hud()
		return
	#Camera Shake
	update_camera(delta)
	
	#TRIPPING OUT ON LOVE
	if tripping and Input.is_action_just_pressed("Jump"):
		
		tripping = false
		recovery_ready = false
		add_style("trip_recovery_jump", 100)
		recovery_timer = 0
		velocity.y = jump_force
		jump_hold_timer = 0.0
		jumping = true
		begin_jump_animation()
		jump_sound.play()
		sliding = false
		update_collision()
		shake (7, 0.2)
		
	#JUMP TRIPPING OUT OF LOVE
	elif trip_sliding and Input.is_action_just_pressed("Jump"):
	
		trip_sliding = false
		trip_slide_timer = 0
		boosted = false
		boost_timer = 0
		add_style("trippy_boing_boing", 75)
		velocity.x = clampf(velocity.x, -max_speed, max_speed)
		velocity.y = jump_force
		begin_jump_animation()
		jump_sound.play()
		sliding = false
		update_collision()
		shake(7, 0.2)
		
	#TRIPPING AND SLIDING
	elif tripping and Input.is_action_just_pressed("Slide"):
		print("TRIP SLIDE ACTVIQATED")
		tripping = false
		recovery_ready = false
		recovery_timer = 0
		trip_sliding = true
		add_style("trip_slide", 125)
		hitstop_effect.play_trip_hitstop()
		trip_slide_timer = trip_slide_duration
		var direction = Input.get_axis("Left","Right")
		if direction == 0:
			direction = signf(velocity.x)
			
		if direction == 0:
			direction = 1
		
		if absf(velocity.x) >= 1200.0:
			add_style("fasty_trip_slip", 100)
		velocity.x = direction * trip_slide_speed
		velocity.y = 0
		
		#BOOSTER
		boosted = true
		boost_timer = trip_slide_duration
		boost_direction = direction 
		sliding = true
		update_collision()
		shake(12, 0.3)
	if cannon_launching:
		move_and_slide()
		update_visuals(delta)
		update_hud()
		return
		
	if Input.is_action_just_pressed("DiveRocket"):
		dive_rocket()
		
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()

		var spikes = get_tree().current_scene.get_node("Spikes")
		if collider == spikes:
			die()
			break
	#STATES OF MOVEMENT
	
	if is_diving and dash_timer > 0.0:
		stop_diving()
	
	handle_wall_mechanics()
	if is_diving:
		update_diving(delta)
	elif tripping:
		
		update_trip(delta)
	
	elif trip_sliding:
		
		update_trip_slide(delta)
		
	elif boosted:
		update_boost(delta)
	elif dash_timer > 0:
		if is_on_floor() and Input.is_action_just_pressed("Slide"):
			sliding = true
			update_collision()
			
	else:
		normal_movement(delta)
	if dead:
		return
	
	apply_slope_physics(delta)
	update_speed_stage()
	update_visuals(delta)
	handle_throwable_input()
#FALL DISTANCE TRACKER
	if not is_on_floor():
		if not airborne:
			airborne = true
			airborne_start_y = global_position.y
			
		fall_distance = maxf(fall_distance, global_position.y - airborne_start_y)
	else:
		airborne = false
		fall_distance = 0.0
		
	#RAMP LAUNCH DETECTIEON
	var grounded_before_move = is_on_floor()
	var fall_speed_before_move := maxf(velocity.y, 0.0)
	
	if grounded_before_move:
		var downhill = get_slope_downhill()
		
		if downhill != Vector2.ZERO:
			was_on_slope = true
			last_slope_uphill = -downhill
			slope_was_uphill = velocity.dot(last_slope_uphill) > 0.0
	
	var impact_speed := absf(velocity.x)
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		if is_instance_valid(collider) and collider.has_method("try_break"):
			collider.try_break(self, impact_speed)
	update_slide_sounds()

	#slide friction paritjclesad aidajidjawdoa;jdoasdawjd i hate this 
	if sliding:
		slide_particle_timer -= delta
		
		if slide_particle_timer <= 0.0:
			spawn_slide_particle()
			slide_particle_timer = slide_particle_interval
	else:
		slide_particle_timer = 0.0

	#a dusty walk
	var can_spawn_walk_dust := (is_on_floor() and absf(velocity.x) > 80.0 and not sliding and not tripping and not trip_sliding and dash_timer <= 0.0 and not aiming_dash)
	if can_spawn_walk_dust:
		walk_dust_timer -= delta
		if walk_dust_timer <= 0.0:
			spawn_walk_dust()
			walk_dust_timer = (walk_dust_intervaL_fast if speed_stage >= 4 else walk_dust_interval_slow)
	else:
		walk_dust_timer = 0.0
	
	#ramp edge luanch
	if was_on_slope and grounded_before_move and not is_on_floor():
		if slope_was_uphill:
			velocity += last_slope_uphill * slope_launch_boost
			add_style("slope_launch", 50)
			jumping = false
			jump_hold_timer = max_jump_hold_time

		was_on_slope = false
		slope_was_uphill = false
	if airborne:
		fall_distance = maxf(fall_distance, global_position.y - airborne_start_y)
	
	if is_on_wall() or is_on_ceiling() or is_on_floor():
		if dash_anim_state != "":
			dash_anim_state = ""
			dash_anim_timer = 0.0
			
			visual.rotation = 0.0
			visual.scale = Vector2.ONE
			visual.position = Vector2(-18, 0)
	handle_enemy_hits(delta)
	if is_on_floor():
		wall_climb_count = 0
		wall_side = 0
		update_movement_sounds(delta)
	update_style_meter(delta)
		
	update_hud()
	#landing detection i got a taste of the glamorous life!!
	if not grounded_before_move and is_on_floor() and fall_speed_before_move > 50.0:
		landing_impact = fall_speed_before_move
		landing()
		land_sound.play()
		spawn_landing_dust()
		update_movement_sounds(delta)
		
#slide sounds
func update_slide_sounds() -> void:
	
	if trip_sliding:
		if slide_sound.playing:
			slide_sound.stop()
		if not trip_slide_sound.playing:
			trip_slide_sound.play()
		
		var speed_ratio := clampf(absf(velocity.x) / trip_slide_speed, 0.0, 1.0)
		trip_slide_sound.pitch_scale = lerpf(0.9, 1.25, speed_ratio)
		
	elif sliding:
		if trip_slide_sound.playing:
			trip_slide_sound.stop()
		if not slide_sound.playing:
			slide_sound.play()
			
		var speed_ratio := clampf(absf(velocity.x) / max_speed, 0.0, 1.0)
		slide_sound.pitch_scale = lerpf(0.85, 1.15, speed_ratio)
		
	else:
		if slide_sound.playing:
			slide_sound.stop()
			
		if trip_slide_sound.playing:
			trip_slide_sound.stop()
#movement sounds
func update_movement_sounds(delta: float) -> void:
		var grounded := is_on_floor()
		var moving := absf(velocity.x) > 80.0
		
		var can_step := grounded and moving and not sliding and not tripping and not trip_sliding and not cannon_launching
		
		if can_step:
			var speed_ratio := clampf(absf(velocity.x) / max_speed, 0.0, 1.0)
			var interval := lerpf(footstep_interval_slow, footstep_interval_fast, speed_ratio)
			footstep_timer -= delta
			if footstep_timer <= 0.0:
				footstep_sound.pitch_scale = randf_range(0.92, 1.08)
				footstep_sound.play()
				footstep_timer = interval
#WALL THINGS
#WALL MECHANICS
func handle_wall_mechanics():
	
	if is_on_floor():
		return
	var momentum_bonus = clampf(absf(velocity.x) / max_speed, 0.0, 1.0)
	
	if dash_timer > 0.0 and jump_buffer_timer > 0.0:
		
		var space = get_world_2d().direct_space_state
		var ray_start = global_position + Vector2(0, -5)
		
		var left_query = PhysicsRayQueryParameters2D.create(ray_start, ray_start + Vector2.LEFT * wall_bounce_detection_distance)
		left_query.exclude = [get_rid()]
		left_query.collision_mask = collision_mask
		
		var right_query = PhysicsRayQueryParameters2D.create(ray_start, ray_start + Vector2.RIGHT * wall_bounce_detection_distance)
		
		right_query.exclude = [get_rid()]
		right_query.collision_mask = collision_mask
		
		var left_result = space.intersect_ray(left_query)
		var right_result = space.intersect_ray(right_query)
		
		var bounce_normal = Vector2.ZERO
		
		if not left_result.is_empty():
			bounce_normal = left_result.normal
		elif not right_result.is_empty():
			bounce_normal = right_result.normal
			
		if bounce_normal != Vector2.ZERO:
			add_style("wall_bounce", 100)
			
			var incoming_velocity = velocity
			
			velocity.x = bounce_normal.x * (wall_bounce_horizontal_force + absf(incoming_velocity.x) * 0.25 * wall_bounce_momentum_loss)
			velocity.y = -wall_bounce_force - absf(incoming_velocity.y) * 0.35 * wall_bounce_vertical_loss
			
			dash_timer = 0.0
			jump_buffer_timer = 0.0
			
			jumping = true
			jump_hold_timer = 0.0
			
			dash_anim_state = ""
			begin_jump_animation()
			jump_sound.play()
			shake(12, 0.25)
			
			return
	#normal wall mechs
	if not is_on_wall():
			return
		
	var wall_normal = get_wall_normal()
	var wall_side_direction = int(signf(wall_normal.x))
		
	if wall_side_direction == 0:
		return
			
	wall_side = wall_side_direction
		
	if jump_buffer_timer <= 0.0:
		return
			
	jump_buffer_timer = 0.0
		
	if Input.get_axis("Left", "Right") == -wall_side_direction and wall_climb_count < max_wall_climbs:
			
		velocity.y = -wall_climb_force * (1.0 + momentum_bonus * wall_momentum_bonus)
		velocity.x = wall_side_direction * wall_climb_horizontal_force
		wall_climb_count += 1
		wall_climb_dash_ready = true
			
	else:
			
			velocity.x = wall_side_direction * wall_jump_horizontal_force
			velocity.y = -wall_jump_force * (1.0 + momentum_bonus * wall_momentum_bonus)
			
			jumping = true
			begin_jump_animation()
			jump_sound.play()
			jump_hold_timer = 0.0
		
#NORMAL MOVEMENT YAY
func normal_movement(delta):

	var direction = Input.get_axis("Left", "Right")
	var slide_pressed = Input.is_action_pressed("Slide")

	if is_on_floor():
		coyote_timer = coyote_time
	else:
		coyote_timer = maxf(coyote_timer - delta, 0.0)

	sliding = slide_pressed and is_on_floor()
	update_collision()

	# SLIDING JUMP
	if sliding and jump_buffer_timer > 0.0:
		if absf(velocity.x) >= 1000.0:
			add_style("speed_slide_jump", 100)
		else:
			add_style("slidy boing boing", 40)
		
		sliding = false
		spawn_jump_dust()
		velocity.y = jump_force
		jump_hold_timer = 0.0
		jumping = true
		coyote_timer = 0.0
		jump_buffer_timer = 0.0
		begin_jump_animation()
		jump_sound.play()
		update_collision()

	# SLIDING MOVEMENT
	if sliding:

		if direction != 0:
			velocity.x += direction * slide_acceleration * delta

		velocity.x = move_toward(
			velocity.x,
			0.0,
			slide_friction * delta
		)

	# NORMAL MOVEMENT
	else:

		var on_ground = is_on_floor()

		var accel = acceleration if on_ground else air_acceleration
		var braking = turn_acceleration if on_ground else air_turn_acceleration
		var drag = friction if on_ground else air_friction
		if on_ground:
			var downhill = get_slope_downhill()
			if downhill != Vector2.ZERO:
				if absf(velocity.x) < 10.0 or signf(velocity.x) == signf(downhill.x):
					drag = slope_friction

		if direction != 0:

			# FASTER DIRECTION REVERSAL
			var reversing := signf(velocity.x) != direction and absf(velocity.x) > 10.0
			if reversing:
				velocity.x = move_toward(
					velocity.x,
					direction * max_speed,
					braking * delta
				)
			

			# NORMAL ACCELERATION
			elif absf(velocity.x) < max_speed:
				velocity.x = move_toward(
					velocity.x,
					direction * max_speed,
					accel * delta
				)

		# STOPPING
		else:
			was_reversing = false
			velocity.x = move_toward(
				velocity.x,
				0.0,
				drag * delta
			)

		# JUMP
		if jump_buffer_timer > 0.0 and coyote_timer > 0.0:
			
			if bhop_timer > 0.0 and is_on_floor():
				
				#perfect bhop
				if bhop_landing_time <= perfect_bhop_window:
					
					bhop_chain = mini(bhop_chain + 1, bhop_max_chain)
					if bhop_chain == 3:
						add_style("bhop_chain", 50)
					var chain_bonus = float(bhop_chain - 1) * bhop_chain_bonus
					var multiplier = minf(perfect_bhop_bonus + chain_bonus, 1.35)
					
					velocity.x *= multiplier
					
					add_style("perfect_bhop", 75)
				#good bhop
				else:
					var chain_bonus = float(maxi(bhop_chain - 1, 0)) * bhop_chain_bonus
					
					var multiplier = minf(good_bhop_bonus + chain_bonus, 1.35)
					
					velocity.x *= multiplier
					
				#speed cap
				velocity.x = clampf(velocity.x, -bhop_speed_cap, bhop_speed_cap)
				
			else:
				#nomrla jump
				bhop_chain = 0
			if is_on_floor():
				spawn_jump_dust()
				
			velocity.y = jump_force
			
			if bhop_timer > 0.0 and bhop_landing_time <= perfect_bhop_window:
				pass
				
			elif bhop_timer > 0.0:
				pass
			if not (bhop_timer > 0.0 and bhop_landing_time <= perfect_bhop_window):
				if absf(velocity.x) >= 1600.0:
					add_style("extreme_speed_jump", 150)
			jump_hold_timer = 0.0
			jumping = true
			coyote_timer = 0.0
			jump_buffer_timer = 0.0
			bhop_timer = 0.0
			begin_jump_animation()
			jump_sound.play()
		# JUMP HEIGHT CONTROL
		if jumping and Input.is_action_pressed("Jump") and velocity.y < 0.0:

			if jump_hold_timer < max_jump_hold_time:

				var speed_bonus = clampf(
					absf(velocity.x) / max_speed,
					0.0,
					1.0
				)

				velocity.y -= jump_hold_force * (
					1.0 + speed_bonus * speed_jump_bonus
				) * delta

			jump_hold_timer += delta

		if Input.is_action_just_released("Jump") or velocity.y >= 0.0:
			jumping = false
			
			
#cannon.
func start_canon_launch(direction: Vector2, distance: float) -> void:
	add_style("cannonball", 35)
	cannon_saved_velocity = velocity
	cannon_direction = direction.normalized()
	cannon_distance_remaining = distance
	cannon_captured = false
#capture cannon
func capture_in_cannon() -> void:
	cannon_saved_velocity = velocity
	cannon_captured = true
	velocity = Vector2.ZERO
#TRIP SLIDE MOVEMENT
func update_trip_slide(delta):

	trip_slide_timer -= delta

	if is_on_floor():
		velocity.y = 0

	update_boost(delta)

	if trip_slide_timer <= 0:
		trip_sliding = false
		sliding = false
		update_collision()

#diving sys the best sys
func start_diving() -> void:
	if is_diving:
		return
		
	is_diving = true
	dive_vertical_speed = dive_start_speed
	
	#this stops vertical movents
	velocity.y = dive_start_speed
	
func stop_diving() -> void:
	is_diving = false
	dive_vertical_speed = 0.0
	
func update_diving(delta: float) -> void:
	if not is_diving:
		if dive_bounce_timer > 0.0:
			dive_bounce_timer = maxf(dive_bounce_timer - delta, 0.0)
		return
		

	var vertical_accel := dive_acceleration
	
	if Input.is_action_pressed("Down"):
		if not dive_bouncing:
			vertical_accel += dive_down_acceleration
			velocity.y = dive_vertical_speed
			
	dive_vertical_speed = move_toward(dive_vertical_speed, dive_max_speed, vertical_accel * delta)
	velocity.y = dive_vertical_speed
	
	var total_speed := velocity.length()
	var control := lerpf(1.0, dive_min_control, clampf(total_speed / dive_control_speed, 0.0, 1.0))
	
	var direction := Input.get_axis("Left", "Right")
	if direction != 0.0:
		velocity.x = clampf(velocity.x + direction * dive_horizontal_acceleration * control * delta, -2200.0, 2200.0)
	else:
		velocity.x = move_toward(
			velocity.x,
			0.0,
			dive_horizontal_drag * control * delta
		)
	if is_on_floor():
		stop_diving()
		
#ROCKET SYS
func dive_rocket() -> void:
	if not is_diving or not dive_rocket_ready:
		return
		
	var direction := (get_global_mouse_position() - global_position).normalized()
	
	if direction == Vector2.ZERO:
		return
		
	velocity += direction * dive_rocket_speed
	dive_vertical_speed = velocity.y
	
	dive_rocket_ready = false
	await get_tree().create_timer(dive_rocket_cooldown).timeout
	dive_rocket_ready = true
#BOOST SYSTEM
func update_boost(delta):

	if boost_timer > 0:
		boost_timer -= delta
		return

	velocity.x = move_toward(
		velocity.x,
		boost_direction * max_speed,
		boost_deceleration * delta
	)

	if absf(velocity.x) <= max_speed:
		velocity.x = clampf(velocity.x, -max_speed, max_speed)
		boosted = false
		
#slopes

func get_slope_downhill() -> Vector2:
	
	if not is_on_floor():
		return Vector2.ZERO
		
	var normal = get_floor_normal()
	var downhill = Vector2(-normal.y, normal.x)
	
	if downhill.y < 0.0:
		downhill = -downhill
		
	if downhill.y < 0.05:
		return Vector2.ZERO
		
	return downhill.normalized()
	
#SLOPE MOMENTUM
func apply_slope_physics(delta):
	if not is_on_floor() or tripping:
		return
		
	var downhill = get_slope_downhill()
	
	if downhill == Vector2.ZERO:
		return
		
	var slope_acceleration = gravity * downhill.y * slope_gravity_scale

	velocity.x += downhill.x * slope_acceleration * delta * 0.35
	
	if signf(velocity.x) == signf(downhill.x) and absf(velocity.x) > 10.0:
		velocity.y += 90.0 * delta
#SPEED STAGES YAY

func update_speed_stage():

	var speed = absf(velocity.x)

	if speed < 200:
		speed_stage = 1

	elif speed < 400:
		speed_stage = 2

	elif speed < 650:
		speed_stage = 3

	elif speed < max_speed:
		speed_stage = 4

	else:
		speed_stage = 5


#LANDING AND TRIPPING WOAH

func landing():
	can_dash = true
	if landing_impact >= 700.0:
		add_style("hard_landing", 50)
	
	var should_dash_slide = downward_dash_active and Input.is_action_pressed("Slide")
	downward_dash_active = false
	
	if should_dash_slide:
		add_style("impact_slide", 100)
		dash_timer = 0.0
		slingshot_rebound_available = false
		
		velocity.y = 0.0
		
		sliding = true
		can_dash = true
		impact_slide_active = true
		impact_slide_dash_used = false
		landing_anim_active = false
		jumping = false
		wall_climb_dash_ready = false
		
		bhop_timer = 0.0
		bhop_chain = 0
		
		update_collision()
		return
	
	landing_anim_active = true
	landing_anim_timer = 0.0
	jumping = false
	
	#bhop window
	if absf(velocity.x) >= bhop_min_speed:
		bhop_timer = bhop_window
		bhop_landing_time = 0.0
	else:
		bhop_timer = 0.0
		bhop_chain = 0

	update_speed_stage()

	var landed_fall_distance = fall_distance
	if landed_fall_distance >= 500.0:
		add_style("long_fall", 75)
	
	if slingshot_rebound_available:
		slingshot_rebound_available = false
		
		if jump_buffer_timer > 0.0 and absf(velocity.x) >= rebound_min_speed:
			
			var input_age = jump_buffer_time - jump_buffer_timer
			var perfect = input_age <= rebound_perfect_window
			
			var rebound_force = rebound_perfect_force if perfect else rebound_good_force
			var momentum_keep = rebound_perfect_momentum if perfect else rebound_good_momentum
			
			velocity.x *= momentum_keep
			velocity.y = -rebound_force
			if perfect:
				add_style("perfect_rebound", 150)
			else:
				add_style("good_rebound", 50)
			jump_buffer_timer = 0.0
			coyote_timer = 0.0
			jumping = true
			jump_hold_timer = max_jump_hold_time
			
			bhop_timer = 0.0
			bhop_chain = 0
			landing_anim_active = false
			sliding = false
			begin_jump_animation()
			jump_sound.play()
			update_collision()
			shake(12 if perfect else 8, 0.22)
			
		airborne = false
		just_rebounded = true
		fall_distance = 0.0
		
		if jump_buffer_timer == 0.0 and jumping:
			return
	if landed_fall_distance >= minimum_trip_fall \
	 and absf(velocity.x) >= minimum_trip_speed:
		start_trip()
		
#STARTING TRIP
func start_trip():
	
	bhop_timer = 0.0
	bhop_chain = 0
	
	special_anim_state = ""
	special_anim_timer = 0.0
	
	landing_anim_active = false

	tripping = true
	sliding = false

	recovery_ready = true
	recovery_timer = recovery_window

	trip_stage = speed_stage
	
	velocity.y = 0
	if trip_stage == 1:
		trip_timer = 0.2
		
	if trip_stage == 2:
		trip_timer = 0.3
		
	if trip_stage == 3: 
		velocity.x *= trip_speed_keep
		trip_timer = trip_speed_3_time
	
	elif trip_stage == 4:
		velocity.x = 0
		trip_timer = trip_speed_4_time
		
	elif trip_stage == 5:
		velocity.x = 0
		trip_timer = trip_speed_5_time

	update_collision()

	shake(5, 0.22)


func update_trip(delta):
	trip_timer -= delta
	
	if trip_stage == 3:
		velocity.x = move_toward(velocity.x, 0 , 90 * delta )
		
	velocity.y = 0
	if trip_timer <= 0:
		tripping = false
		if trip_stage == 5:
			die()
		else:
			recovery_ready = false


#SLINGSHOT DASH

func _input(event):

	if dead:
		return
	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_LEFT:

			if event.pressed:
				
				if not can_dash:
					return
				sliding = false
				update_collision()

				aiming_dash = true
				dash_pull_frozen = false
				Engine.time_scale = dash_aim_time_scale

				mouse_start = get_viewport().get_mouse_position()
			else:

				if aiming_dash:

					aiming_dash = false
					Engine.time_scale = 1.0
					var pull = mouse_start - get_viewport().get_mouse_position()

					if pull.length() >= dash_min_drag:
						launch_dash(pull)

#dash exec
func launch_dash(pull):
	if not can_dash:
		return
		
	if wall_climb_dash_ready:
		add_style("wall_climb_dash", 125)
		wall_climb_dash_ready = false
		
	afterimage_active = true
	afterimage_timer = 0.0
	afterimage_alpha = 0.55
	afterimage_was_airborne = not is_on_floor()
		
	var is_second_chain_dash = impact_slide_active and not impact_slide_dash_used
	var is_third_chain_dash = impact_slide_active and impact_slide_dash_used
	
	if is_second_chain_dash:
		impact_slide_dash_used = true
		add_style("GOING ONCE", 50)
	elif is_third_chain_dash:
		impact_slide_active = false
		impact_slide_dash_used = false
		add_style("GOING TWICE", 100)
	dash_anim_state = "launch"
	dash_anim_timer = 0.0
	
	var direction = pull.normalized()
	downward_dash_active = direction.y >= 0.65
	var strength = clampf(pull.length(), dash_min_drag, dash_max_drag)
	var bonus = strength * dash_bonus
	if strength >= dash_max_drag * 0.9:
		add_style("max_pull_dash", 75)
	elif pull.length() >= 300.0:
		add_style("long_dash", 30)
	dash_sound.play()

	#TRIP DASH
	if tripping:
		can_dash = false
		add_style("trip_dash", 200, trip_dash_speed)
		velocity = direction * trip_dash_speed
		hitstop_effect.play_trip_hitstop()

		tripping = false
		trip_sliding = false
		sliding = false

		recovery_ready = false
		recovery_timer = 0

		boosted = true
		boost_timer = trip_dash_boost_time
		boost_direction = signf(velocity.x)

		update_collision()

		dash_timer = dash_lock_time

		shake(15, 0.35)

	#NORMAL RECOVERY DASH
	elif recovery_ready:
		slingshot_rebound_available = true
		can_dash = false
		add_style("recovery_dash", 225, recovery_dash_speed + bonus)

		velocity = direction * (recovery_dash_speed + bonus)

		recovery_ready = false
		recovery_timer = 0

		dash_timer = dash_lock_time

		shake(11, 0.30)

	#NORMAL DASH
	else:
		
		slingshot_rebound_available = true
		can_dash = false

		velocity = direction * (dash_speed + bonus)

		dash_timer = dash_lock_time

		shake(6, 0.16)
	
	if is_second_chain_dash:
		can_dash = true
#collision of slide

func update_collision():

	var capsule = collision.shape as CapsuleShape2D

	if capsule == null:
		return

	if sliding:

		capsule.height = slide_height
		collision.position.y = 19.0
		visual.position.y = 7

	else:

		capsule.height = normal_height
		collision.position.y = 12.0
		visual.position.y = 0.0
#COMBAT SYS

func handle_enemy_hits(delta):

	# REDUCE HIT COOLDOWNS
	for enemy in enemy_hit_cooldowns.keys():
		enemy_hit_cooldowns[enemy] -= delta

		if enemy_hit_cooldowns[enemy] <= 0:
			enemy_hit_cooldowns.erase(enemy)

	# ENEMY CHECKER
	var areas = attack_detector.get_overlapping_areas()

	for area in areas:


		if area.name != "Hurtbox":
			continue

		var enemy = area.get_parent()


		if not enemy.has_method("take_damage"):
			continue

		if enemy_hit_cooldowns.has(enemy):
			continue

		var damage = 0
		var knockback = Vector2.ZERO
		var hit = false
		if is_diving:
			damage = fallslide_damage
			dive_enemy_bounce()
			hit = true
			shake(8, 0.18)
		#hi lol trip slide hit
		if not hit and trip_sliding:
			add_style("trip_slide_hit", 125)
			damage = fallslide_damage
			knockback = velocity.normalized() * 500.0
			hit = true
			shake(12, 0.3)
		# maced
		elif Input.is_action_pressed("Slide") and not is_on_floor() and velocity.y > 0:
			add_style("MACE ATTACK", 150)
			
		if not hit and velocity.length() >= 1600.0:
			add_style("TOTEM POPPER", 125)
			damage = fallslide_damage

			var direction = signf(velocity.x)

			if direction == 0:
				direction = signf(visual.scale.x)

			knockback = Vector2(
				direction * fallslide_bounce_x,
				-fallslide_bounce_y
			)

			velocity = knockback
			hit = true

			shake(12, 0.3)

		# DASH HIT
		elif dash_timer > 0:
			add_style("dash_hit", 75)

			damage = dash_hit_damage

			knockback = velocity.normalized() * 500.0

			velocity.y = -dash_hit_bounce

			can_dash = true
			dash_timer = 0

			hit = true

			shake(8, 0.2)

		# SPEED RAM
		elif speed_stage >= 3 and not sliding:

			if speed_stage == 3:
				add_style("ram_stage_3", 25)
				damage = ram_stage_3_damage
			elif speed_stage == 4:
				add_style("ram_stage_4", 50)
				damage = ram_stage_4_damage
			elif speed_stage == 5:
				add_style("ram_stage_5", 75)
				damage = ram_stage_5_damage

			knockback = Vector2(
				signf(velocity.x) * ram_knockback,
				-150.0
			)

			hit = true

			shake(5, 0.15)

		if hit:

			enemy_hit_cooldowns[enemy] = 0.35
			enemy.take_damage(damage, knockback)
#tung tung enemy bounce
func dive_enemy_bounce() -> void:
	if not is_diving:
		return
		
	var bounce_strength := dive_bounce_base + (maxf(dive_vertical_speed, 0.0) * dive_bounce_speed_bonus)
	dive_bounce_timer = dive_bounce_duration
	
	is_diving = false
	dive_bouncing = true
	dive_bounce_timer = dive_bounce_duration
	
	dive_vertical_speed = -bounce_strength
	velocity.y = -bounce_strength
	
	var nudge_direction := signf(velocity.x)
	if nudge_direction == 0.0:
		nudge_direction = facing_sign
		
	velocity.x += nudge_direction * dive_horizontal_nudge
#AIM ARROW SYS

func update_aim_arrow():
	if not aiming_dash:
		aim_arrow.visible = false
		return
		
	var pull = mouse_start - get_viewport().get_mouse_position()
	
	aim_arrow.visible = true
	aim_pivot.global_rotation = pull.angle()
	
	#SKETCHY STRECHY
	var arrow_length = clampf(pull.length(), dash_min_drag, dash_max_drag)
	
	var texture_width = aim_arrow.texture.get_width()
	
	aim_arrow.scale.x = arrow_length / texture_width
	
	#FUNC FOR UPDATE
func _process(_delta):
		update_aim_arrow()
		
func begin_jump_animation():
	jump_anim_timer = 0.0
	landing_anim_active = false
	landing_anim_timer = 0.0
	
#MANUAL FRAMES
func play_manual_frames(anim_name: String, first_frame : int, last_frame : int, hold_frame : int, delta: float) -> bool:
		if special_anim_state != anim_name:
			special_anim_state = anim_name
			special_anim_timer = 0.0
			
		visual.animation = anim_name
		visual.stop()
		
		var fps = visual.sprite_frames.get_animation_speed(anim_name)
		
		if fps <= 0.0:
			fps = 10.0
			
		special_anim_timer += delta
		var frame_count = last_frame - first_frame + 1
		var frame_index = int(special_anim_timer * fps)
		
		if frame_index < frame_count:
			visual.frame = first_frame + frame_index
			return false
			
		visual.frame = hold_frame
		return true
#to squash and to stretch
func update_movement_squash(delta: float) -> void:
	var target_scale := Vector2.ONE
		
	#to land and squish
	if landing_anim_active and landing_anim_timer < 0.10:
		target_scale = Vector2(
			1.0 + landing_squash_amount,
			1.0 - landing_squash_amount
		)
		
	#to jump and stretch
	elif not is_on_floor() and velocity.y < -100.0:
		target_scale = Vector2(
			1.0 - jump_stretch_amount,
			1.0 + jump_stretch_amount
		)
	#to stretch at speeds
	elif absf(velocity.x) >= 1600.0:
		var speed_ratio := clampf((absf(velocity.x) - 1600.0) / 1900.0, 0.0, 1.0)
		target_scale = Vector2(1.0 + 0.12 * speed_ratio, 1.0 - 0.12 * speed_ratio)
	var recovery_speed := landing_squash_recovery
	
	if not is_on_floor() and velocity.y < -100.0:
		recovery_speed = jump_stretch_recovery
		
	visual.scale = visual.scale.lerp(
		target_scale,
		clampf(delta * recovery_speed, 0.0, 1.0)
	)
#animates visuality
func update_visuals(delta):

	#DEAD
	if dead:
		return

	if dive_bouncing:
		dive_bounce_timer = maxf(dive_bounce_timer - delta, 0.0)
		if dive_bounce_timer <= 0.0:
			dive_bouncing = false
	# dashlunch
	if dash_anim_state == "launch" or dash_anim_state == "settle":
		visual.animation = dash_pull_animation
		visual.stop()

		var dash_angle = velocity.angle()
		var facing_left = absf(dash_angle) > PI / 2.0

		if facing_left:
			dash_angle = wrapf(dash_angle + PI, -PI, PI)

		visual.flip_h = facing_left
		visual.scale = Vector2(1.0, 0.92 if dash_anim_state == "launch" else 1.0)
		visual.rotation = dash_angle

		if dash_anim_state == "launch":
			visual.frame = 4 if dash_anim_timer < 0.10 else 5
		else:
			visual.frame = 6 if dash_anim_timer < 0.10 else 7

		dash_anim_timer += delta

		if dash_anim_timer >= 0.20:
			if dash_anim_state == "launch":
				dash_anim_state = "settle"
				dash_anim_timer = 0.0
			else:
				dash_anim_state = ""
				dash_anim_timer = 0.0

		return

	# DASH AIMING
	if aiming_dash:
		visual.animation = dash_pull_animation
		visual.speed_scale = 1.0
		visual.stop()

		var pull = mouse_start - get_viewport().get_mouse_position()

		if pull.length() < dash_min_drag:
			visual.frame = 0
			visual.rotation = 0.0
			visual.flip_h = facing_sign < 0
			visual.scale = Vector2.ONE
			visual.position = Vector2(-15 if facing_sign > 0 else 15, 0)
		else:
			visual.frame = 3

			var target_angle = pull.angle()
			var facing_left = absf(target_angle) > PI / 2.0

			if facing_left:
				target_angle = wrapf(target_angle + PI, -PI, PI)

			visual.flip_h = facing_left
			dash_visual_angle = lerp_angle(dash_visual_angle, target_angle, 12.0 * delta)
			visual.rotation = dash_visual_angle
			visual.position = Vector2(-15, -5).rotated(dash_visual_angle)
			visual.scale = Vector2.ONE

		return

	# NORMAL FACING
	if absf(velocity.x) > 20.0:
		facing_sign = signf(velocity.x)

	visual.flip_h = facing_sign < 0

	# TRIPPING ROTATION
	if tripping:
		visual.rotation += delta * 17.0 * signf(velocity.x if velocity.x != 0 else 1.0)
	else:
		visual.rotation = lerp_angle(visual.rotation, 0.0, 10.0 * delta)

	# TRIP SLIDE: 0-5, HOLD 6
	if trip_sliding:
		play_manual_frames("trip_slide", 0, 5, 6, delta)
		return

	# TRIP: 0-5, HOLD 6
	if tripping:
		play_manual_frames("trip", 0, 5, 6, delta)
		return

	# TRIP RETURN: 7-9
	if special_anim_state == "trip":
		var finished = play_manual_frames("trip", 7, 9, 9, delta)

		if finished:
			special_anim_state = ""

		return

	# SLIDE: 0-3, HOLD 4
	if sliding:
		play_manual_frames("slide", 0, 3, 4, delta)
		return

	# NORMAL ANIMATIONS
	special_anim_state = ""
	visual.rotation = lerp_angle(visual.rotation, 0.0, 10.0 * delta)
	visual.speed_scale = 1.0

	if not is_on_floor():
		if visual.animation != "jump":
			visual.play("jump")

		if jump_anim_timer < 0.09:
			visual.frame = 0
		elif velocity.y < -120.0:
			visual.frame = 1
		elif velocity.y <= 120.0:
			visual.frame = 2
		else:
			visual.frame = 3

		jump_anim_timer += delta

	elif landing_anim_active:
		visual.animation = "jump"
		visual.stop()
		visual.frame = 4 if landing_anim_timer < 0.12 else 5

		landing_anim_timer += delta

		if landing_anim_timer >= 0.28:
			landing_anim_active = false

	elif absf(velocity.x) > 10.0:
		if visual.animation != "run":
			visual.play("run")
	else:
		if visual.animation != "idle":
			visual.play("idle")

	visual.position.x = -18
	visual.position.y = 0.0
	update_movement_squash(delta)
#dash refill
func refill_dash():
	can_dash = true
	
#throw objects
func handle_throwable_input():
	#PICK UP
	if Input.is_action_just_pressed("Interact") and held_object == null:
		for area in pickup_range.get_overlapping_areas():
			if area.is_in_group("throwable_objects"):
				held_object = area
				held_object.set_held(true)
				break
				
	#keeps object bei=sidesp layer
	if held_object != null:
		held_object.global_position = global_position + Vector2(0, -35)
		
	#throw actually
	if Input.is_action_just_pressed("Throw Object") and held_object != null:
		var direction = (get_global_mouse_position() - global_position).normalized()
		var end_position = global_position + direction * 2000.0
		
		var query = PhysicsRayQueryParameters2D.create(global_position, end_position)
		query.exclude = [get_rid()]
		query.collide_with_areas = true
		query.collide_with_bodies = true
		
		var result = get_world_2d().direct_space_state.intersect_ray(query)
		
		var hit_position = end_position
		var target: Object = null
		
		if not result.is_empty():
			hit_position = result.position
			target = result.collider
			
		var thrown = held_object
		held_object = null
		
		if target != null:
			thrown.on_thrown_hit(target, hit_position, direction)
		else:
			thrown.global_position = hit_position
			thrown.set_held(false)
#CAMERA SHAKE

func shake(strength, duration):

	shake_strength = strength
	shake_time = duration


func update_camera(delta):

	if shake_time > 0:

		shake_time -= delta

		camera.offset = Vector2(
			randf_range(-shake_strength, shake_strength),
			randf_range(-shake_strength, shake_strength)
		)

	else:

		camera.offset = Vector2.ZERO
#dust
func spawn_landing_dust():
	var dust = landing_dust_scene.instantiate()
	var direction := signf(velocity.x)
	get_tree().current_scene.add_child(dust)
	dust.global_position = global_position + Vector2(-10 - (direction * 12), 42)
	dust.scale = Vector2(0.1, 0.1)
	
	var size := remap(landing_impact, 150.0, 1000.0, 0.65, 1.5)
	size = clampf(size, 0.65, 1.5)
	
	dust.scale = Vector2.ONE * size
#jump dust
func spawn_jump_dust():
	var dust = jump_dust_scene.instantiate()
	get_tree().current_scene.add_child(dust)
	dust.global_position = global_position + Vector2(0, 40)
	
#nghh walking dust
func spawn_walk_dust():
	if walk_dust_scene == null:
		return
		
	var dust = walk_dust_scene.instantiate()
	get_tree().current_scene.add_child(dust)
	
	var direction := facing_sign
	
	var behind_offset := -50 * direction
	
	dust.global_position = global_position + Vector2(behind_offset, 42)
	
	dust.setup(speed_stage, direction)
#slide particleYIPPIE
func spawn_slide_particle() -> void:
	var particle := Polygon2D.new()
	var size := randf_range(3.0, 7.0)
	particle.polygon = PackedVector2Array([Vector2(-size, - size * 0.5), Vector2(size, 0), Vector2(-size * 0.5, size * 0.5)])
	particle.color = [Color("#ffe34d"), Color("#ffbd32"), Color("#fff18a")].pick_random()
	var direction := signf(velocity.x)
	if direction == 0:
		direction = 1
		
	get_tree().current_scene.add_child(particle)
	particle.global_position = global_position + Vector2(-direction * 20.0, 60.0)
	var particle_velocity := Vector2(-direction * randf_range(80.0, 220.0), randf_range(-150.0, -40.0))
	
	var tween := create_tween()
	tween.set_parallel(true)
	
	tween.tween_property(particle, "position", particle.position + particle_velocity * 0.18, 0.18)
	
	tween.tween_property(particle, "modulate:a", 0.0, 0.18)
	tween.tween_property(particle, "scale", Vector2.ZERO, 0.18)
	tween.chain().tween_callback(particle.queue_free)
	
#dash afterimages
func spawn_afterimage():
	var ghost = Sprite2D.new()
	get_tree().current_scene.add_child(ghost)
	
	ghost.texture = visual.sprite_frames.get_frame_texture(visual.animation, visual.frame)
	ghost.global_transform = visual.global_transform
	ghost.flip_h = visual.flip_h
	ghost.modulate = Color(0.3, 0.9, 1.0, afterimage_alpha)
	ghost.z_index = visual.z_index - 1
	
	var tween = ghost.create_tween()
	tween.tween_property(ghost, "modulate:a", 0.0, 0.55)
	tween.tween_callback(ghost.queue_free)
#HUD

func update_hud():
	
	var hud = get_node_or_null("HUD/Readout")
	
	if hud == null:
		return
		
	var total_speed = velocity.length()
	
	hud.text = str(roundi(total_speed))
	
	if total_speed >= 3000.0:
		hud.add_theme_color_override("font_color", Color.RED)
	elif total_speed >= 1800:
		hud.add_theme_color_override("font_color", Color.YELLOW)
	else:
		hud.add_theme_color_override("font_color", Color("#D8EEFF"))
#STYLE SYSTEM YIPPI

func add_style(action: String, points: int, move_speed: float = -1.0):
	
	if style_combo_timer <= 0.0:
		style_multiplier = 1.0
		last_style_action = ""
		
	if last_style_action == "":
		pass
	elif action == last_style_action:
		style_multiplier -= style_multiplier_loss
	else:
		style_multiplier += style_multiplier_gain
		
	style_multiplier = clampf( style_multiplier, style_multiplier_min, style_multiplier_max)
	last_style_action = action
	
	#SPEEDBONUS
	if move_speed < 0.0:
		move_speed = velocity.length()
		
	var speed_factor = lerpf(0.5, 1.5, clampf(move_speed / 1800.0, 0.0, 1.0))
	
	var uses = style_action_uses.get(action, 0)
	var decay_index = mini(uses, action_decay.size() - 1)
	var decay = action_decay[decay_index]
	
	style_action_uses[action] = uses + 1
	
	var awarded_points = roundi(points * style_multiplier * speed_factor * decay)
	
	style_score += awarded_points
	
	var found_action = false
	
	for entry in recent_actions:
		if entry["action"] == action:
			entry["count"] += 1
			entry["points"] += awarded_points
			found_action = true
			break
			
	if not found_action:
		recent_actions.push_front({
			"action": action,
			"points": awarded_points,
			"count": 1
		})
		
	if recent_actions.size() > 5:
		recent_actions.pop_back()
		
	update_action_history()
	
	style_combo_timer = style_combo_duration
	
	update_style_display()
func update_action_history():
	var rows = [
		$HUD/StyleMeter/ActionHistory/Action1,
		$HUD/StyleMeter/ActionHistory/Action2,
		$HUD/StyleMeter/ActionHistory/Action3,
		$HUD/StyleMeter/ActionHistory/Action4,
		$HUD/StyleMeter/ActionHistory/Action5
	]
	
	
	for i in range(rows.size()):
		var name_label = rows[i].get_node("ActionName")
		var points_label = rows[i].get_node("ActionPoints")
		
		
		if i < recent_actions.size():
			var entry = recent_actions[i]
			var action_text = entry["action"].replace("_", " ").to_upper()
			
			if entry["count"] > 1:
				action_text += " x" + str(entry["count"])
				
			name_label.text = action_text
			points_label.text = "+" + str(entry["points"])
		else:
			name_label.text = ""
			points_label.text = ""
			
		if recent_actions.size() > 0:
			var newest_row = rows[0]
			var newest_points = newest_row.get_node("ActionPoints")
			
			newest_row.modulate.a = 0.0
			
			var tween = create_tween()
			tween.tween_property(newest_row, "modulate:a", 1.0, 0.15)
			
			newest_points.scale = Vector2.ONE
			var score_tween = create_tween()
			score_tween.tween_property(newest_points, "scale", Vector2(1.12, 1.12), 0.08).set_ease(Tween.EASE_OUT)
			score_tween.tween_property(newest_points, "scale", Vector2.ONE, 0.12)
			
	var grounded := is_on_floor()
	var moving := absf(velocity.x) > 80.0
func update_style_meter(delta):
	
	if style_combo_timer > 0.0:
		style_combo_timer -= delta
		
		if style_combo_timer <= 0.0:
			style_combo_timer = 0.0
			style_multiplier = 1.0
			last_style_action = ""
			style_action_uses.clear()
			
			if style_score >= 50000:
				style_score = 49999 # T -> SS
			elif style_score >= 25000:
				style_score = 24999 # SS -> S
			elif style_score >= 10000:
				style_score = 9999 # S -> A
			elif style_score >= 5000:
				style_score = 4999 # A -> B
			elif style_score >= 2000:
				style_score = 1999 # B -> C
			elif style_score >= 500:
				style_score = 499 # C -> D
				
	style_score = maxi(0, style_score - roundi(15.0 * delta))
	update_style_display()
		
func update_style_display():
	var rank = "D"
	var rank_title = "DESTRUCTIVE"
	var lower_threshold = 0
	var upper_threshold = 500

	if style_score >= 50000:
		rank = "T"
		rank_title = "TRIPWIRE"
		lower_threshold = 50000
		upper_threshold = 50000
	elif style_score >= 25000:
		rank = "SS"
		rank_title = "SUPREME"
		lower_threshold = 25000
		upper_threshold = 50000
	elif style_score >= 10000:
		rank = "S"
		rank_title = "SICK"
		lower_threshold = 10000
		upper_threshold = 25000
	elif style_score >= 5000:
		rank = "A"
		rank_title = "ADMIRAL"
		lower_threshold = 5000
		upper_threshold = 10000
	elif style_score >= 2000:
		rank = "B"
		rank_title = "BEGINNER"
		lower_threshold = 2000
		upper_threshold = 5000
	elif style_score >= 500:
		rank = "C"
		rank_title = "CUCUMBER"
		lower_threshold = 500
		upper_threshold = 2000
	
	match rank:
		"D":
			rank_image.add_theme_color_override("font_color", Color("#999999"))
		"C":
			rank_image.add_theme_color_override("font_color", Color("#55D66B"))
		"B":
			rank_image.add_theme_color_override("font_color", Color("#FFE04B")) 
		"A":
			rank_image.add_theme_color_override("font_color", Color("#FF9638"))
		"S":
			rank_image.add_theme_color_override("font_color", Color("#45A9FF"))
		"SS":
			rank_image.add_theme_color_override("font_color", Color("#B56BFF"))
		"T":
			rank_image.add_theme_color_override("font_color", Color("#FF386B"))
	rank_name.text = rank_title
	multiplier_label.text = "x" + str(snappedf(style_multiplier, 0.1))
	current_rank = rank
	rank_image.text = rank

	rank_progress.value = (style_combo_timer / style_combo_duration) * 100.0
#death of dying

func die():
	if dead:
		return
		
	dead = true
	slide_sound.stop()
	trip_slide_sound.stop()
	velocity = Vector2.ZERO
	die_sound.play()
	Engine.time_scale = 1.0
	
	aiming_dash = false
	tripping = false
	trip_sliding = false
	sliding = false
	boosted = false
	dash_anim_state = ""
	visual.rotation = 0.0
	visual.flip_h = facing_sign < 0
	visual.scale = Vector2.ONE
	visual.position = Vector2(-18, 0)
	
	visual.sprite_frames.set_animation_loop("death", false)
	
	visual.stop()
	visual.animation = "death"
	visual.frame = 0
	visual.play()
	
	set_physics_process(false)
	
	await visual.animation_finished
	get_tree().current_scene.get_node("DeathTransition").play_death_transition()


func _on_timer_manager_timer_expired() -> void:
	die()



func _on_timer_trigger_body_entered(body: Node2D) -> void:
	pass


func _on_timer_canceller_body_entered(body: Node2D) -> void:
	pass


func _on_diving_orb_body_entered(body: Node2D) -> void:
	pass 


func _on_spikes_body_entered(body: Node2D) -> void:
	pass
