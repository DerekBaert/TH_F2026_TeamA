extends StaticBody2D
signal Win

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Win.emit()
		$ColorRect/Dolphin2.frame = 2
