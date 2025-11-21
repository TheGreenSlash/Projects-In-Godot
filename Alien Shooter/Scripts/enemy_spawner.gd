extends Node2D
signal enemy_spawned(enemy_instance)
signal path_enemy_spawned(path_enemy_instance)

var enemy1_Scene = preload("res://Scenes/enemy1.tscn")
var pathenemy = preload("res://Scenes/path_enemy.tscn")

@onready var Spawn_Positions = $SpawnPositions
 

func _on_timer_timeout():
	spawn_enemy()

func spawn_enemy():
	var spawn_position_array = Spawn_Positions.get_children()
	var random_positon = spawn_position_array.pick_random()
	
	var enemy1_instance = enemy1_Scene.instantiate()
	enemy1_instance.global_position = random_positon.global_position
	emit_signal("enemy_spawned", enemy1_instance)
	
	
#	add_child(enemy1_instance)
	


func _on_path_enemy_timer_timeout():
	spawn_path_enemy() 

func spawn_path_enemy():
	var path_enemy_instance = pathenemy.instantiate()
	emit_signal("path_enemy_spawned", path_enemy_instance)
	
