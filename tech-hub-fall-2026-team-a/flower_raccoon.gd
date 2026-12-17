extends StaticBody2D
@onready var animation = $AnimationPlayer
@onready var sprite = $Sprite2D
var flowerstage = 0
var flowercounter = 0

func _on_button_pressed() -> void:
	animation.play("Lifting")
	flowercounter += 1
	pass # Replace with function body.

func _physics_process(_delta: float) -> void:
	if flowercounter == 5:
		flowercounter = 0
		flowerstage += 1

	if flowerstage == 3:
		flowerstage = randi_range(3,5)
		flowercounter = 6
	if animation.current_animation != "Lifting":
		animation.play("BuffIdle")
	$"../Shower/Flower".frame = flowerstage
	if flowercounter == 6:
		print("Grown")
		$"Victory Shine".show()
