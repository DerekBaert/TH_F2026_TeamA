extends Control
var MinigamesMax = 5 #maximum ammount of minigames
@onready var minigameLimiter = Var.Minigame

func _ready() -> void:
	Var.gameWin = false
	$TransitionPlayer.play("TransitionIn")
	$"Song Of Garbage".play()
	Minigame()
	SpeedUp()
	
	$Instructions.frame = Var.Minigame

	Engine.time_scale = Var.timeMult
	if Var.Lives == 0:
		get_tree().change_scene_to_file("res://Gameover.tscn")
func SceneSwitch():
	match Var.Minigame:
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
		5:
			get_tree().change_scene_to_file("res://Minigames!/ocean_cleaning.tscn")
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

func Minigame():
	Var.Minigame = randi_range(0,MinigamesMax)
	print(Var.Minigame)
	print(minigameLimiter)
	if Var.Minigame == minigameLimiter:
		Minigame()
		
func SpeedUp():
	if Var.SpeedupScore >=5:
		Var.SpeedupScore = 0
		Var.timeMult += 0.1
		$TransitionPlayer.play("SpeedUp")
		$"Sound Effects".play()
