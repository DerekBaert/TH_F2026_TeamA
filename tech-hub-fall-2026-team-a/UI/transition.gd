extends Control

func _ready() -> void:
	Sig.gameEnd.connect(endTransition)

func endTransition():
	$AnimationPlayer.play("MinigameEnd")

func moveGame():
	get_tree().change_scene_to_file("res://Sleeping.tscn")
	pass
