extends Node2D

@export var next_level : PackedScene = null
@onready var start = $Start
@onready var player = $Player
@onready var exit = $Exit
@onready var deathzone = $Deathzone
@onready var hud = $UI/HUD
@onready var ui_layer = $UI
@export var level_time = 5
@export var is_final_level = false
@onready var trap = $Traps/SpikeBall


var time_left 
var win = false

func _process(delta):
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	elif Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()

func _ready():
	
	player.global_position = start.get_spawn_pos()
	var traps = get_tree().get_nodes_in_group("traps")
	for trap in traps:
		trap.touched_player.connect(_on_trap_touched_player)
	exit.body_entered.connect(_on_exit_body_entered)
	deathzone.body_entered.connect(_on_deathzone_body_entered)
	
	var timer_node = Timer.new()
	timer_node.name = "level_timer"
	timer_node.wait_time = 1
	timer_node.timeout.connect(_on_level_timer_timeout)
	add_child(timer_node)
	timer_node.start()
	time_left = level_time
	hud.set_time_label(time_left) 
#	if AudioPlayer.level_num ==  2:
#		$Traps/SpikeBall/AnimationPlayer.play("move_vertical")
	if trap.stage_no == 1:
		$Traps/SpikeBall/AnimationPlayer.play("move_vertical")
	
	
	
func _on_level_timer_timeout():
	if win == false:
		
		time_left -= 1
		
		hud.set_time_label(time_left)
		if time_left < 0:
			reset_player()
			time_left = level_time
			hud.set_time_label(time_left)

func _on_deathzone_body_entered(body):
	reset_player()


func _on_trap_touched_player():
	
	reset_player()
	

func reset_player():
	AudioPlayer.play_sfx("hurt")
	player.velocity = Vector2.ZERO
	player.global_position = start.get_spawn_pos()
	



func _on_exit_body_entered(body):
	if body is Player:
		if is_final_level || next_level != null:
			exit.animate()
			player.active = false
			win = true
			
			
			await get_tree().create_timer(1.5).timeout
			if is_final_level:
				ui_layer.show_win_screen(is_final_level)
			else:
				get_tree().change_scene_to_packed(next_level)


 
