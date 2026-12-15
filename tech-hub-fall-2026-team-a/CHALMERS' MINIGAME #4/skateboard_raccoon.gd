extends CharacterBody2D

var WIN = false
@export var SPEED = 400.0
const JUMP_VELOCITY = -600.0
signal hit


func _ready():
	$AnimatedSprite2D.play()
	$AnimatedSprite2D.animation = "roll"
	await get_tree().create_timer(1).timeout

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$JumpSoundEffect.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	velocity.x = SPEED
	move_and_slide()
	


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("Teleporter"):
		print("touched teleporter")
		position = Vector2(70, 199)
	else:
		WIN = true
		hit.emit()
		print("touched")
		$AnimatedSprite2D.animation = "Stopped"
		print(WIN) #victory thingy
		while SPEED > 1:
			SPEED -= 25
			move_and_slide()
		SPEED = 0

func _on_timer_timer_ended() -> void:
	if WIN == true:
		Func.gobackWin()
	else:
		Func.gobackLose()
