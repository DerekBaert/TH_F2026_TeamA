extends Control

func _ready() -> void:
	Sig.gameEnd.connect(endTransition)

func endTransition():
	$AnimationPlayer.play("MinigameEnd")

func moveGame():
	if Var.gameWin == true:
		Func.gobackWin()
	else:
		Func.gobackLose()
	pass
