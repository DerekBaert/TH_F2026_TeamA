extends Node2D
var win = false

func _ready() -> void:
	$BackgroundMusic.play()


func TimerEnded() -> void:
	Sig.gameEnd.emit()

func _on_time_timeout() -> void:
	if win == false:
		Func.gobackLose()
	elif win == true: 
		Func.gobackWin()


func _on_bed_win() -> void:
	win = true
	pass # Replace with function body.
