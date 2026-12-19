extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$BackgroundTrack.play()
	Var.score1 = 0
	Var.score2 = 0
	Var.SpeedupScore = 0
	Var.Lives = 4
