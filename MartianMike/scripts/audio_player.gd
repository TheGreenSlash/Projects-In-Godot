extends Node

var hurt = preload("res://assets/audio/hurt.wav")
var jump = preload("res://assets/audio/jump.wav")

func play_sfx(sfx_name: String):
	
	var sound = null
	if sfx_name == "jump":
		sound = jump
	elif sfx_name == "hurt":
		sound = hurt
	else:
		print("Wrong sound name buddy")
		return
	var sfx = AudioStreamPlayer.new()
	sfx.stream = sound
	
	add_child(sfx)
	sfx.play()
	await sfx.finished
	sfx.queue_free()
	


