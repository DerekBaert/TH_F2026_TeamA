extends Control
@onready var digit1 = $Digit1
@onready var digit2 = $Digit2
func _process(delta: float) -> void:
	digit1.frame = Var.score1
	digit2.frame = Var.score2
	if Var.score1 == 10:
		Var.score1 = 0
		Var.score2 += 1
