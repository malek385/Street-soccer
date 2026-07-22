extends KinematicBody2D

var speed = 300
var gravity = 800
var velocity = Vector2.ZERO

func _physics_process(delta):
	velocity.y += gravity * delta
	
	velocity.x = 0
	if Input.is_action_pressed("ui_right"):
		velocity.x = speed
	if Input.is_action_pressed("ui_left"):
		velocity.x = -speed
		
	if is_on_floor() and Input.is_action_pressed("ui_up"):
		velocity.y = -450
		
	velocity = move_and_slide(velocity, Vector2.UP)
