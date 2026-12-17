extends Node2D
func _ready() -> void:
	Var.gameWin = false
	$BackgroundMusic.play()
	$"Background/Victory Shine".hide()
	pass


func TimerEnded() -> void:
	Sig.gameEnd.emit()

func _on_bed_win() -> void:
	Var.gameWin = true
	$"Background/Victory Shine".show()
	pass # Replace with function body.
