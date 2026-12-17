extends Control
var points : int = 0
var pointsmax = 15

func _ready():
	Var.liftWin = false

func _process(_delta):
	if Var.canPlay == true:
		if Input.is_action_just_pressed("jump"):
			points += 1
			$Outscreen/Timer/AnimatedSprite2D.play("mash")

	if points >= pointsmax and Var.liftWin == false:
		WinCondition()
		Var.liftWin = true
func WinCondition():
	print("YIPPPEEEE XANDER STINKY")
	#Func.gobackWin()
	pass


func timerEnd() -> void:
	if Var.liftWin == true:
		Var.gameWin = true
	Sig.gameEnd.emit()
	pass # Replace with function body.


func _on_button_button_up() -> void:
	$Outscreen/Button/AnimatedSprite2D.frame = 0
	pass # Replace with function body.


func _on_button_button_down() -> void:
	$Outscreen/Button/AnimatedSprite2D.frame = 1
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	Var.canPlay == false
	Sig.raccoonmanExplosion.emit()
	pass # Replace with function body.
