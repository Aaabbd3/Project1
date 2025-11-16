extends StaticBody2D

@onready var Animate = $AnimatedSprite2D
@onready var Area = $Area2D
@onready var Collide = $CollisionShape2D
@onready var SPAWN = load("res://PowerUP.tscn")
@export var BASE = 0
@export var ITEM = 0
var COUNT = 0

func _ready() -> void:
	Animate.frame = BASE

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	
	if Main.START == true:
		Animate.frame = BASE
		Collide.disabled = false
		Area.monitoring = true
		Animate.visible = true
		if BASE == 1 and ITEM == 4:
			ITEM = 5
		
	if BASE == 2:
		Collide.disabled = true
	
	if Area.monitoring == true:
		if Area.has_overlapping_bodies() == true:
			Area.monitoring = false
			if BASE == 1 and ITEM == 0 and Main.BIG == true:
				Break()
			else:
				Bounce()
		
func Break():
	Main.SCORE += 50
	Animate.global_position.y -= 16
	await get_tree().create_timer(0.3).timeout
	Collide.disabled = true
	Area.monitoring = false
	Animate.visible = false
	Animate.global_position.y += 16
	
func Bounce():
	if BASE == 2:
		Animate.frame = 0
	Animate.global_position.y -= 32
	await get_tree().create_timer(0.3).timeout
	Animate.global_position.y += 32
	if BASE != 1 or ITEM != 0:
		Spawn()
	else:
		Area.monitoring = true
	
func Spawn():
	if ITEM == 1:
		Animate.frame = 4
		if Main.BIG == true:
			var PowerUp = SPAWN.instantiate()
			PowerUp.position = global_position
			PowerUp.TYPE = 2
			get_parent().add_child(PowerUp)
		else:
			var PowerUp = SPAWN.instantiate()
			PowerUp.position = global_position
			PowerUp.TYPE = 1
			get_parent().add_child(PowerUp)
	if ITEM == 2:
		Animate.frame = 4
		var PowerUp = SPAWN.instantiate()
		PowerUp.position = global_position
		PowerUp.TYPE = 3
		get_parent().add_child(PowerUp)
	if ITEM == 3:
		Animate.frame = 4
		var PowerUp = SPAWN.instantiate()
		PowerUp.position = global_position
		PowerUp.TYPE = 4
		get_parent().add_child(PowerUp)
	if ITEM == 4:
		Animate.frame = 4
		var PowerUp = SPAWN.instantiate()
		PowerUp.position = global_position
		PowerUp.TYPE = 5
		get_parent().add_child(PowerUp)
	if ITEM == 5:
		COUNT += 1
		var PowerUp = SPAWN.instantiate()
		PowerUp.position = global_position
		PowerUp.TYPE = 5
		get_parent().add_child(PowerUp)
		Area.monitoring = true
		if COUNT == 5:
			ITEM = 4
		
