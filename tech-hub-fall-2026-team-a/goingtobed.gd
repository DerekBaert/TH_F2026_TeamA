extends Node2D
var win = false

func _ready() -> void:
	$BackgroundMusic.play()
	$"Background/Victory Shine".hide()
	pass


func TimerEnded() -> void:
	Sig.gameEnd.emit()
	
func _on_time_timeout() -> void:
	if win == false:
		Func.gobackLose()
	elif win == true: 
		Func.gobackWin()


func _on_bed_win() -> void:
	win = true
	$"Background/Victory Shine".show()
	pass # Replace with function body.
