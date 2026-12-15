extends Control
@onready var counter = $Bomb/Counter
@onready var bomb = $Bomb
@export var seconds := 10
signal timerEnded
func _process(_delta: float) -> void:
	bomb.frame = seconds
	counter.frame = seconds
	if seconds < 0:
		$KABOOM.play()
		timerEnded.emit()
	pass

func _on_second_timer_timeout() -> void:
	seconds -=1
	$TickingClock.play()
	print(seconds)
	pass # Replace with function body.
