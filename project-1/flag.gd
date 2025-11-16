extends Area2D

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if has_overlapping_areas() == true:
		var Player = get_overlapping_areas()[0].get_parent()
		Player.Victory = true
		Player.D = 1
		monitoring = false
