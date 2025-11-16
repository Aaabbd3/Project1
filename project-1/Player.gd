extends CharacterBody2D


@onready var Animate = $AnimatedSprite2D
@onready var Collide = $CollisionShape2D
@onready var Area = $Area2D
@onready var Attack = load("res://WaterBall.tscn")
var JUMP_TIME = 30
var FORM = ""
var D = 1
var IFrames = 0
var CD = 0
var TIME = 0
var Blink = 0
var Hit = false
var ACCELERATION = 4
var MAX_SPEED = 400
var Victory = false
var Switch = false

func _physics_process(delta: float) -> void:
	
	if Hit == true and IFrames <= 0:
		IFrames = 4
		if FORM != "":
			Main.BIG = false
			Main.WATER = false
			FORM = ""
			Main.TRANSFORM = true
		else:
			JUMP_TIME = 15
			Collide.disabled = true
			Animate.play("Defeat")
			Main.PAUSE = true
			await get_tree().create_timer(2).timeout
			Main.PAUSE = false
			velocity.x = 0
			velocity.y -= 600

	if global_position.y < 128 and global_position.y > 0:
		Main.DEAD = true
		Main.PAUSE = true
		global_position.y = -2000
	
	if Main.START == true:
		Start()
		
	if Main.GOLD == true:
		IFrames = 4
		if TIME < 0:
			Main.GOLD = false
			TIME = 0
			IFrames = 0
		if Main.TRANSFORM == true and TIME == 0:
			TIME = 10
			Main.TRANSFORM = false
	
	if Main.WATER == true:
		FORM = "Water "
		if Main.TRANSFORM == true:
			Animate.play("Water Form")
			Main.PAUSE = true
			if Animate.animation_finished and Animate.frame > 6:
				await get_tree().create_timer(0.15).timeout
				Main.PAUSE = false
				Main.TRANSFORM = false
	elif Main.BIG == true:
		FORM = "Big "
		if Main.TRANSFORM == true:
			Main.PAUSE = true
			Animate.play("Big Form")
			if Animate.frame_changed and Animate.frame > 0:
				Collide.scale += Vector2(1.0 / 54.0, 1.0 / 40.0)
				Area.scale += Vector2(1.0 / 54.0, 1.0 / 40.0)
			if Animate.animation_finished and Animate.frame > 3:
				await get_tree().create_timer(0.15).timeout
				Main.PAUSE = false
				Main.TRANSFORM = false
	else:
		FORM = "" 
		if Main.TRANSFORM == true and Main.GOLD == false:
			Main.PAUSE = true
			Animate.play_backwards("Big Form")
			if Animate.frame_changed and Animate.frame < 4:
				Collide.scale -= Vector2(1.0 / 54.0, 1.0 / 40.0)
				Area.scale -= Vector2(1.0 / 54.0, 1.0 / 40.0)
			if Animate.animation_finished and Animate.frame < 1:
				await get_tree().create_timer(0.15).timeout
				Main.PAUSE = false
				Main.TRANSFORM = false
	
	if Main.PAUSE == true:
		velocity = Vector2(0, 0)
	if Main.PAUSE == false and Victory == false:
		
		if IFrames > 0:
			if Blink > 0:
				if TIME > 3:
					Blink -= 2 * delta
				elif TIME > 0.1:
					Blink -= 2.5 * delta
				else: 
					Blink -= 2 * delta 
			if TIME > 0:
				TIME -= 1 * delta
			IFrames -= 1 * delta
			if Blink <= 0:
				Blink = 1
				if z_index == 2:
					z_index = -2
				else:
					z_index = 2
			Hit = false
		if IFrames <= 0:
			z_index = 2
		
		if is_on_floor() and velocity.x < 0:
			Animate.flip_h = true
			D = -1
		if is_on_floor() and velocity.x > 0:
			Animate.flip_h = false
			D = 1

		if velocity.x == 0 and Animate.animation != FORM + "Jump" and Collide.disabled == false:
			Animate.play(FORM + "Idle")
		if not is_on_floor() and JUMP_TIME >= 30 or not is_on_floor() and Animate.animation != FORM + "Jump":
			velocity += get_gravity() * delta * 2

		var direction := Input.get_axis("ui_left", "ui_right")
		if direction and Collide.disabled == false:
			if Input.is_action_pressed("Run"):
				ACCELERATION = 20
				MAX_SPEED = 1000
			else:
				ACCELERATION = 4
				MAX_SPEED = 400

			if is_on_floor() and Animate.animation != FORM + "Jump":
				Animate.play(FORM + "Walk")
			if velocity.x > 0 and direction == -1 or velocity.x < 0 and direction == 1:
				velocity.x = move_toward(velocity.x, MAX_SPEED * direction, ACCELERATION * 3)
			if velocity.x < MAX_SPEED and velocity.x > -MAX_SPEED:
				velocity.x = move_toward(velocity.x, MAX_SPEED * direction, ACCELERATION)
		else:
			velocity.x = move_toward(velocity.x, 0, ACCELERATION * 2)

		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
				Animate.play(FORM + "Jump")
				JUMP_TIME = 0
		if Animate.animation == FORM + "Jump" and Collide.disabled == false:
			if Input.is_action_pressed("ui_accept") and JUMP_TIME < 30:
				velocity.y = -432 
				JUMP_TIME += 1
			if Input.is_action_just_released("ui_accept") or is_on_ceiling():
				JUMP_TIME = 30
			if Animate.frame > 3 and is_on_floor():
				Animate.play(FORM + "Idle")
				
		if CD > 0:
			CD -= 1 * delta
		if Input.is_action_just_pressed("Attack") and Main.WATER == true and Collide.disabled == false and CD <= 0:
			CD = 1
			var Ball = Attack.instantiate()
			Ball.position = global_position
			Ball.Direction = D
			get_parent().add_child(Ball)
	
	if Victory == true:
		if Switch == false:
			Switches()
			Switch = true
		
		if D == 1 and is_on_floor():
			D = 2
			velocity = Vector2(300, -400)
		
		if D != 1 and not is_on_floor():
			velocity += get_gravity() * delta * 2
		if D == 2 and is_on_floor():
			velocity.x = 0
			D = 3
			Switch = false
		
		if D == 3 and global_position.x >= 13088:
			velocity.x = 0
			z_index = -1
			Main.PAUSE = true
	
	move_and_slide()
	
func Start():
	await get_tree().create_timer(3).timeout
	global_position = Vector2(480, -192)
	FORM = ""
	Collide.disabled = false
	Collide.scale = Vector2(1, 1)
	Area.scale = Vector2(1, 1)
	D = 1
	JUMP_TIME = 30
	
func Switches():
	if D == 1:
		velocity = Vector2(0,0)
		await get_tree().create_timer(1).timeout
		Animate.play(FORM + "Jump")
		velocity.y = 100
	if D == 3:
		Animate.play(FORM + "Walk")
		velocity.x = 300
		
