extends StaticBody2D

@onready var animation = $AnimationPlayer
@onready var Explosion = $Explosion
@onready var sprite = $Sprite2D

func _ready() -> void:
	Var.canPlay = true
	Sig.raccoonmanExplosion.connect(_Explosion)
func _physics_process(_delta):
	if Var.canPlay == true:
		if Input.is_action_just_pressed("jump"):
			animation.play("Lifting")
			
		if animation.current_animation != "Lifting":
			animation.play("BuffIdle")
			
		


func _on_button_pressed() -> void:
	if Var.canPlay == true:
		animation.play("Lifting")
		if animation.current_animation != "Lifting":
			animation.play("BuffIdle")
		pass # Replace with function body.

func _Explosion():
	Explosion.play("Explosion")

func _AnimCheck() -> void:
	Var.canPlay = false
	if Var.liftWin == true:
		animation.play("Win")
	else:
		animation.play("Lifting")
	print("Anim check done")
