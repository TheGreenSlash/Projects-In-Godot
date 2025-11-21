extends Control
@onready var score = $Score
@onready var lives = $LivesLeft


func set_score_label(new_score):
	score.text = "SCORE: " + str(new_score)

func set_lives_left(lives_left):
	lives.text = str(lives_left)
