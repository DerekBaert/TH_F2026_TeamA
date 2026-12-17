extends Node2D
@onready var Shooting = $Shooting

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	
	Shooting.play("ShotOne")
	print("jsmes is best leder")
	pass # Replace with function body.


func _on_button_2_pressed() -> void:
	
	Shooting.play("ShotTwo")
	print("lalal")
	pass # Replace with function body.


func _on_button_3_pressed() -> void:
	
	Shooting.play("ShotThree")
	pass # Replace with function body.
