extends Node
signal Win

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("SadShark")

func _on_area_2d_area_entered(area: Area2D) -> void:
	$AnimatedSprite2D.play("SavedShark")
	Win.emit()
