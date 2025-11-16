extends Node2D

@onready var Coin = load("res://Coins.tscn")
@onready var Enemies = load("res://Enemies.tscn")
var BIG = false
var WATER = false
var GOLD = false
var TRANSFORM = false
var LIVES = 3
var SCORE = 0
var COINS = 0
var TIME = 400
var PAUSE = false
var DEAD = false
var START = false

func _ready() -> void:
	Start()

func _process(delta: float) -> void:
	if PAUSE == false and TIME > 0:
		TIME -= (5.0 / 2.0) * delta
	
	if COINS == 100:
		COINS = 0
		LIVES += 1
		
	if LIVES > 99:
		LIVES = 99
		
	if TIME == 0:
		TIME = 400
		DEAD = true
	
	if DEAD == true:
		DEAD = false
		Start() 
		LIVES -= 1 
		

func Start():
	if LIVES < 1:
		LIVES = 3
		COINS = 0
		SCORE = 0
	if TIME < 400:
		START = true
	PAUSE = true
	BIG = false
	WATER = false
	GOLD = false
	TRANSFORM = false
	await get_tree().create_timer(0.2).timeout
	var Coined = Coin.instantiate()
	Coined.position = Vector2(0, 0)
	add_child(Coined)

# TODO: Make player slide down flag and enter castle
#		Create Start, Game Over, and Victory Screens
