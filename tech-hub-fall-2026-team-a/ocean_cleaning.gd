extends Node2D
var win = false

func _ready() -> void:
	$"Victory Shine".hide()
	$backgroundSTREAMPlayer.play()

func TimerEnded() -> void:
	Sig.gameEnd.emit()

func _on_time_timeout() -> void:
	if win == false:
		Func.gobackLose()
	elif win == true: 
		Func.gobackWin()


func _on_dolphin_win() -> void:
	win = true
	$"Victory Shine".show()


func _on_shark_win() -> void:
	win = true
	$"Victory Shine".show()
