extends CharacterBody2D

@onready var Animate = $AnimatedSprite2D
@onready var Area = $Area2D
@onready var Collide = $CollisionShape2D
@export var TYPE = 0
var APPLY = false
var BOUNCE = false
var SPEED = 350

func _ready() -> void:
	Collide.disabled = true

func _physics_process(delta: float) -> void:
	
	if Main.START == true:
		queue_free()
		
	if Main.PAUSE == false:
		
		if APPLY == true and is_on_wall():
			SPEED = -350
		
		if is_on_floor() and BOUNCE == true:
			velocity.y -= 700

		if not is_on_floor() and APPLY == true:
			velocity += get_gravity() * delta
			Collide.disabled = false
			Area.collision_mask = 2
			
		if TYPE == 0:
			if Animate.animation != "Coin Collect":
				Animate.play("Coin Float")
			Area.collision_mask = 2
			if Area.has_overlapping_bodies() == true:
				Animate.play("Coin Collect")
				velocity.y = -128
			if Animate.animation_finished and Animate.frame > 5:
				await get_tree().create_timer(0.15).timeout
				Main.SCORE += 200
				Main.COINS += 1
				queue_free()
		if TYPE == 1:
			Animate.play("Big")
			if APPLY == false:
				global_position.y -= 160 * delta
			await get_tree().create_timer(0.5).timeout
			APPLY = true
			velocity.x = SPEED
			if Area.has_overlapping_bodies() == true and APPLY == true:
				Main.TRANSFORM = true
				Main.BIG = true
				Main.SCORE += 1000
				queue_free()
		if TYPE == 2:
			Animate.play("Water")
			if APPLY == false:
				global_position.y -= 160 * delta
			await get_tree().create_timer(0.5).timeout
			APPLY = true
			if Area.has_overlapping_bodies() == true and APPLY == true:
				if Main.BIG == true:
					Main.TRANSFORM = true
					Main.WATER = true
					Main.SCORE += 1000
					queue_free()
				else:
					Main.TRANSFORM = true
					Main.BIG = true
					Main.SCORE += 1000
					queue_free()
		if TYPE == 3:
			Animate.play("Life")
			if APPLY == false:
				global_position.y -= 160 * delta
			await get_tree().create_timer(0.5).timeout
			APPLY = true
			velocity.x = SPEED
			if Area.has_overlapping_bodies() == true and APPLY == true:
				Main.LIVES += 1
				queue_free()
		if TYPE == 4:
			Animate.play("Gold")
			if APPLY == false:
				global_position.y -= 160 * delta
			await get_tree().create_timer(0.5).timeout
			APPLY = true
			BOUNCE = true
			velocity.x = SPEED
			if Area.has_overlapping_bodies() == true and APPLY == true:
				Main.TRANSFORM = true
				Main.GOLD = true
				Main.SCORE += 1000
				queue_free()
		if TYPE == 5:
			Animate.play("Coin Box")
			global_position.y -= 128 * delta
			if Animate.animation_finished and Animate.frame > 7:
				await get_tree().create_timer(0.15).timeout
				Main.SCORE += 200
				Main.COINS += 1
				queue_free()
	move_and_slide()
