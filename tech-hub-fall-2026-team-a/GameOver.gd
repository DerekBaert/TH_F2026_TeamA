extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$GameOver.play()
	Var.Lives = 4
	Engine.time_scale = 1
	Var.timeMult = 1
