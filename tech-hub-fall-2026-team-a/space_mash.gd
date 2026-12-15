extends Control
var points : int = 0
var pointsmax = 15
var win = false

func _process(_delta):
	if Input.is_action_just_pressed("jump"):
		points += 1
		$Outscreen/Timer/AnimatedSprite2D.play("mash")
	if points >= pointsmax and win == false:
		Sig.raccoonmanExplosion.emit()
		win = true
		
	if points >= pointsmax and win == true:
		Sig.raccoonmanWin.emit()
		WinCondition()
		
func WinCondition():
	print("YIPPPEEEE XANDER STINKY")
	#Func.gobackWin()
	


func _on_timer_timer_ended() -> void:
	if win == true:
		Func.gobackWin()
	else:
		Func.gobackLose()
	pass # Replace with function body.


func _on_button_button_up() -> void:
	$Outscreen/Button/AnimatedSprite2D.frame = 0
	pass # Replace with function body.


func _on_button_button_down() -> void:
	$Outscreen/Button/AnimatedSprite2D.frame = 1
	pass # Replace with function body.
