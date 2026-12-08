extends Control
var Minigame :int = randi_range(0,4)
func _ready() -> void:
	$Instructions.frame = Minigame
	$TransitionPlayer.play("TransitionIn")
	if Var.Lives == 0:
		get_tree().change_scene_to_file("res://Gameover.tscn")
	
	if Var.SpeedupScore >=5:
		Var.SpeedupScore = 0
		Var.timeMult += 0.1
		$TransitionPlayer.play("SpeedUp")
	Engine.time_scale = Var.timeMult
func SceneSwitch():
	match Minigame:
		0:
			get_tree().change_scene_to_file("res://Minigames!/Goingtobed.tscn")
		1:
			get_tree().change_scene_to_file("res://Dodge game folder by chalmers/THING.tscn")
		2:
			get_tree().change_scene_to_file("res://Minigames!/space_mash.tscn")
		3:
			get_tree().change_scene_to_file("res://Minigames!/button_mash.tscn")
		4:
			get_tree().change_scene_to_file("res://CHALMERS' MINIGAME #4/tireGame.tscn")
		_:
			pass
pass
# get_tree().change_scene_to_file("")

func ChangeMinigames() -> void:
	SceneSwitch()
	pass # Replace with function body.


func TransitionTimer() -> void:
	$TransitionPlayer.play("TransitionOut")
	pass # Replace with function body.
