extends Node2D
signal touched_player

@export var stage_no = 0

func _on_area_2d_body_entered(body):
	if body is Player:
		touched_player.emit()
		
