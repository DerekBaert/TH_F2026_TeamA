extends AnimatedSprite2D
@onready var shower = $"."
func _process(delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	shower.play("Water")
	pass # Replace with function body.
