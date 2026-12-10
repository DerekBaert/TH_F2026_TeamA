extends StaticBody2D
signal Win

func _on_area_2d_body_entered(body: Node2D) -> void:
	Win.emit()
	pass # Replace with function body.
