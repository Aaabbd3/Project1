extends CharacterBody2D

@onready var Collide = $CollisionShape2D
@onready var Animate = $AnimatedSprite2D
@onready var Area = $Area2D
var Direction = 0
var Hit = false
const SPEED = 400.0

func _ready() -> void:
	Animate.pause()

func _physics_process(delta: float) -> void:

	if Main.START == true:
		queue_free()

	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Hit == false:
		Animate.pause()
		velocity.x = 0
		if Area.has_overlapping_bodies():
			var Player = Area.get_overlapping_bodies()[0]
			if Player.global_position.x < global_position.x:
				Direction = 1
			else:
				Direction = -1
			Player.IFrames += 0.2
			Hit = true
			Area.set_collision_mask_value(5, true)
			
	if Hit == true:
		Animate.play("Spinning")
		velocity.x = Direction * SPEED
		if is_on_wall():
			Direction *= -1
		if Area.has_overlapping_areas():
			var Enemy = Area.get_overlapping_areas()[0].get_parent()
			Enemy.Hit = true

	move_and_slide()
