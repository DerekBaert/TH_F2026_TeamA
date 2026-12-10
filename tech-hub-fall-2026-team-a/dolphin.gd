extends StaticBody2D
signal Win

func _on_area_2d_body_entered(body: Node2D) -> void:
	Win.emit()
	$ColorRect/Dolphin2.frame = 2
	pass # Replace with function body.
