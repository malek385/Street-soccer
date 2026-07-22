extends KinematicBody2D

var speed = 220
var gravity = 800
var jump_force = -450
var velocity = Vector2.ZERO

onready var ball = get_node("../Ball")

func _ready():
	print("AI Ready")

func _physics_process(delta):

	print("AI Working")

	velocity.y += gravity * delta
	velocity.x = 0

	if ball != null:

		print("Ball Found")

		if ball.position.x > position.x + 20:
			velocity.x = speed

		elif ball.position.x < position.x - 20:
			velocity.x = -speed

		if is_on_floor():
			if ball.position.y < position.y - 40:
				velocity.y = jump_force

	velocity = move_and_slide(velocity, Vector2.UP)
