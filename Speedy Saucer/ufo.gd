extends RigidBody2D

var force = 1500


# Called when the node enters the scene tree for the first time.
func _ready():
	pass

func _process(delta):
	
	if Input.is_action_pressed("move_up"):
		apply_force(Vector2(0 ,-force))
	if Input.is_action_pressed("move_down"):
		apply_force(Vector2(0, force))
	if Input.is_action_pressed("move_left"):
		apply_force(Vector2(-force, 0))
	if Input.is_action_pressed("move_right"):
		apply_force(Vector2(force, 0))
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.



