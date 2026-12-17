extends Control
@onready var counter = $Bomb/Counter
@onready var bomb = $Bomb
@export var seconds := 10
signal timerEnded
func _process(_delta: float) -> void:
	bomb.frame = seconds
	counter.frame = seconds
	if Var.gameWin == true:
		$"Second Timer".wait_time = 0.50
	if seconds < 0:
		timerEnded.emit()
	pass

func _on_second_timer_timeout() -> void:
	seconds -=1
	$TickingClock.play()
	print(seconds)
	pass # Replace with function body.
