extends Control
var points : int = 0
var pointsmax = 20
var win = false

func _process(_delta):
	if Input.is_action_just_pressed("jump"):
		points += 1
		%Label2.text = str(points)
		$Outscreen/Timer/AnimatedSprite2D.play("mash")

	if points >= pointsmax and win == false:
		win = true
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


func _on_losing_progress_timer_timeout() -> void:
	points -= 1
	%Label2.text = str(points)
	print(points)
	if 0 >= points:
		points = 0
