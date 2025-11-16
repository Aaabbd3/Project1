extends Area2D

@export var Output = Vector2(0,0)
@export var INPUT = "ui_down"
var Travel = false
var Out = false


@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if has_overlapping_areas() == true:
		var ARRAY = get_overlapping_areas()
		var player = ARRAY[0].get_parent()
		if Input.is_action_just_pressed(INPUT) and Travel == false:
			Travel = true
			player.velocity = Vector2(0, 0)
			await get_tree().create_timer(2).timeout
			player.global_position = Output
			Travel = false
			if INPUT == "ui_right":
				if Main.BIG == true:
					player.velocity.y = -65
				else:
					player.velocity.y = -50
				await get_tree().create_timer(2).timeout
			player.JUMP_TIME = 30
			player.Collide.disabled = false
		if Travel == true:
			player.JUMP_TIME = 15
			player.Animate.animation = player.FORM + "Jump"
			player.Collide.disabled = true
			if INPUT == "ui_down":
				if Main.BIG == true:
					player.global_position.y += 0.5
				else:
					player.global_position.y += 0.3
			else:
				if Main.BIG == true:
					player.global_position.x += 0.5
				else:
					player.global_position.x += 0.2
