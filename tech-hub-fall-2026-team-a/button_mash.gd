extends Control

var points : int = 0
var pointsmax = 15
var win = false
func _on_button_pressed() -> void:
	points += 1

func _ready() -> void:
	Var.canPlay = true
	$"FlowerRaccoon/Victory Shine".hide()

func _process(delta: float) -> void:
	pass
func WinCondition():
	print("YIPPPEEE")
	Func.gobackWin()


func _on_timer_timer_ended() -> void:
	if points >= pointsmax and win == false:
		win = true
		WinCondition()
	else:
		Func.gobackLose()
	pass # Replace with function body.


func _on_button_button_up() -> void:
	$Outscreen/Button/AnimatedSprite2D.frame = 0
	pass # Replace with function body.


func _on_button_button_down() -> void:
	$Outscreen/Button/AnimatedSprite2D.frame = 1
	pass # Replace with function body.
