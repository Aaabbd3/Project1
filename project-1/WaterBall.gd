extends CharacterBody2D

@onready var Area = $Area2D
const SPEED = 320
const JUMP_VELOCITY = -400.0
@export var Direction = 0

func _physics_process(delta: float) -> void:
	
	if Main.START == true:
		queue_free()
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_on_floor():
		velocity.y = JUMP_VELOCITY

	velocity.x = Direction * SPEED 
	
	rotation_degrees += 6 
	
	if Area.has_overlapping_areas():
		var Enemy = Area.get_overlapping_areas()[0].get_parent()
		if Enemy.Play == true and Enemy.Collide.disabled == false:
			Enemy.Hit = true
			queue_free()
	
	if is_on_wall():
		queue_free()
	
	move_and_slide()
