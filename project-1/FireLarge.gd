extends CharacterBody2D

@onready var Animate = $AnimatedSprite2D
@onready var Collide = $CollisionShape2D
@onready var Area = $Area2D
@onready var Area2 = $Area2D2
@onready var Helm = load("res://RedHelm.tscn")
const SPEED = 150.0
const JUMP_VELOCITY = -400.0
var Delay = 0
var Direction = -1
var Hit = false
var Play = false
var Position = Vector2(0,0)
var Position2 = Vector2(0,0)

func _ready() -> void:
	Animate.flip_h = true
	Position = global_position
	
func _physics_process(delta: float) -> void:

	if Main.START == true:
		Start()

	if Main.PAUSE == false and Play == true:
		
		if Hit == true and velocity.x != 0:
			Defeat()
		
		if not is_on_floor() and (velocity.x != 0 or velocity.y != 0):
			velocity += get_gravity() * delta * 2
		
		if Hit == false:
			
			Position2 = global_position
			
			if Delay > 0:
				Delay -= 1 * delta
			if Delay < 0:
				Delay = 0
				
			if is_on_wall() and Animate.flip_h == true and Delay == 0:
				Delay += 2
				Direction = 1
				Animate.flip_h = false
			if is_on_wall() and Animate.flip_h == false and Delay == 0:
				Delay += 2
				Direction = -1
				Animate.flip_h = true
				
			velocity.x = Direction * SPEED
			
			if Area.has_overlapping_bodies() == true:
				var Player = Area.get_overlapping_bodies()[0]
				Player.Hit = true
			elif Area2.has_overlapping_bodies() == true:
				Hit = true
				var Player = Area2.get_overlapping_bodies()[0]
				Defeat()
				Player.velocity.y = -432
			
	move_and_slide()
	
func Defeat():
			velocity.x = 0
			Collide.disabled = true
			Animate.play("Defeat")
			await get_tree().create_timer(2).timeout
			velocity.x = 0
			velocity.y -= 600
			var Firehelm = Helm.instantiate()
			Firehelm.position = Position2
			get_parent().add_child(Firehelm)
			await get_tree().create_timer(2).timeout
			Main.SCORE += 100
			velocity.y = 0
			
func Start():
	global_position = Position
	Play = false
	Animate.play("Walk")
	Collide.disabled = false
	Hit = false
