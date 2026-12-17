extends Node
signal Win
var win = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("SadShark")


func _on_dolphin_win() -> void:
	win = true
	pass # Replace with function body.


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("shark reached")
	if body.name == "Player":
		print("sharksaved")
		$AnimatedSprite2D.play("SavedShark")
		Win.emit()
