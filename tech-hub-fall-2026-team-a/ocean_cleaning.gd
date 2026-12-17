extends Node2D
var animal = randi_range(1,2)
func _ready() -> void:
	Var.gameWin == false
	$"Victory Shine".hide()
	$backgroundSTREAMPlayer.play()
	if animal == 1:
		$Shark.visible = true
	else:
		$Dolphin.visible = true

func TimerEnded() -> void:
	Sig.gameEnd.emit()
	
func _on_dolphin_win() -> void:
	Var.gameWin = true
	$"Victory Shine".show()


func _on_shark_win() -> void:
	Var.gameWin = true
	$"Victory Shine".show()
