extends Node2D

@onready var player = $Player
@onready var hud = $UI/HUD
@onready var UI = $UI

@onready var enemy_hit_sound = $EnemyHitSound
@onready var player_died = $PlayerDied
@onready var ship_breached = $ShipBreached

var game_over = preload("res://Scenes/game_over_screen.tscn")


var lives = 3
var score = 0
var end = 0

func _ready():
	hud.set_score_label(score)



func _on_enemy_deathzone_area_entered(area):
	area.queue_free()
	end += 1
	if end == 1:
		ship_breached.play()
		player.die()
		await get_tree().create_timer(1.5).timeout
		var game_over_screen = game_over.instantiate()
		game_over_screen.set_score(score)
		UI.add_child(game_over_screen)
	
	
	
func _on_character_body_2d_took_damage():
	lives -= 1
	player_died.play()
	hud.set_lives_left(lives)
	if lives < 1:
		player.die()
		
		await get_tree().create_timer(1.5).timeout
		var game_over_screen = game_over.instantiate()
		game_over_screen.set_score(score)
		UI.add_child(game_over_screen)
		
		
		


func _on_enemy_spawner_enemy_spawned(enemy_instance):
	add_child(enemy_instance)
	enemy_instance.connect("enemy_died", _on_enemy_died)
	
func _on_enemy_died():
	score += 10
	hud.set_score_label(score)
	enemy_hit_sound.play()


func _on_enemy_spawner_path_enemy_spawned(path_enemy_instance):
	add_child(path_enemy_instance)
	path_enemy_instance.enemy.connect("enemy_died", _on_enemy_died)
