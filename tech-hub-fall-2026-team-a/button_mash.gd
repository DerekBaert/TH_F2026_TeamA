extends Control

var points : int = 0
var pointsmax = 15
func _on_button_pressed() -> void:
	points += 1

func _ready() -> void:
	Var.gameWin = false
	Var.canPlay = true
	$"FlowerRaccoon/Victory Shine".hide()

func _process(_delta: float) -> void:
	if points == pointsmax:
		Var.gameWin = true
	pass
func WinCondition():
	print("YIPPPEEE")
	Func.gobackWin()


func _on_timer_timer_ended() -> void:
	Sig.gameEnd.emit()
	pass # Replace with function body.


func _on_button_button_up() -> void:
	$Outscreen/Button/AnimatedSprite2D.frame = 0
	pass # Replace with function body.


func _on_button_button_down() -> void:
	$Outscreen/Button/AnimatedSprite2D.frame = 1
	pass # Replace with function body.
