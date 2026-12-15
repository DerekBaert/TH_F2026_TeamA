extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"BackgroundMusic".play()
	$"Victory Shine".hide()


func _on_tire_raccoon_hit() -> void:
	$"Victory Shine".show()
