extends Camera2D

@onready var Player = $"../Player"
@onready var Score = $Score
@onready var Coins = $Coins
@onready var TIME = $Time
@onready var LIVES = $Lives
@onready var START = $"Start Level"
@onready var Head = $"Clieve Head"
@onready var Over = $"Game Over"
@onready var Area = $Area2D

func _ready() -> void:
	Start()
	
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if Main.START == true:
		await get_tree().create_timer(0.1).timeout
		Main.START = false
		await get_tree().create_timer(2).timeout
		Start()
	
	if Main.PAUSE == false and Main.DEAD == false and Player.Victory == false:
		if Player.global_position.y > 129:
			global_position = Vector2(10016, 480)
		else:
			global_position.y = -448 
			if Player.global_position.x > global_position.x:
				position.x = Player.global_position.x
	
	if Main.LIVES > 9:
		LIVES.text = "x   " + str(Main.LIVES)
	else:
		LIVES.text = "x    " + str(Main.LIVES)
	
	if Main.TIME > 99:
		TIME.text = str(int(Main.TIME))
	elif Main.TIME > 9:
		TIME.text = "0" + str(int(Main.TIME))
	else:
		TIME.text = "00" + str(int(Main.TIME))
	
	if Main.COINS < 10:
		Coins.text = "x0" + str(Main.COINS)
	else:
		Coins.text = "x" + str(Main.COINS)
		
	if Main.SCORE > 99999:
		Score.text = str(Main.SCORE)
	elif Main.SCORE > 9999:
		Score.text = "0" + str(Main.SCORE)
	elif Main.SCORE > 999:
		Score.text = "00" + str(Main.SCORE)
	elif Main.SCORE > 99:
		Score.text = "000" + str(Main.SCORE)
	elif Main.SCORE > 9:
		Score.text = "0000" + str(Main.SCORE)
	else:
		Score.text = "000000"
		
	if Area.has_overlapping_areas() == true:
		var Enemy = Area.get_overlapping_areas()[0].get_parent()
		Enemy.Play = true

func Start():
	global_position = Vector2(512, 448)
	if Main.LIVES > 0:
		LIVES.visible = true
		START.visible = true
		Head.visible = true
	else:
		Over.visible = true
	await get_tree().create_timer(3).timeout
	Main.PAUSE = false
	LIVES.visible = false
	START.visible = false
	Head.visible = false
	Over.visible = false
	global_position = Vector2(512, -448)
	Main.TIME = 400
