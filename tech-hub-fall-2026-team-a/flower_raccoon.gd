extends StaticBody2D
@onready var animation = $AnimationPlayer
@onready var sprite = $Sprite2D

func _on_button_pressed() -> void:
	animation.play("Lifting")

	pass # Replace with function body.

func _physics_process(_delta: float) -> void:
	if animation.current_animation != "Lifting":
		animation.play("BuffIdle")
