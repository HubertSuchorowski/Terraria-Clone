extends RigidBody2D

enum States { Idle, Walk, Jump }

var state: States = States.Idle

var move_speed = 200.0
var jump_power = 400.0
var isOnTheGround = false

@onready var _animation_player = $AnimatedSprite2D
@onready var _raycast = $RayCast2D


func _physics_process(_delta):
	
	isOnTheGround = _raycast.is_colliding()
	
	var input_vector = Vector2.ZERO

	match state:
		
		States.Idle:
			_animation_player.play("default")
			
			if Input.is_action_pressed("move_right") or Input.is_action_pressed("move_left"):
				change_state(States.Walk)
			
			elif Input.is_action_just_pressed("jump") and isOnTheGround:
				linear_velocity.y = -jump_power
				change_state(States.Jump)
	
		States.Walk:
			if Input.is_action_pressed("move_right"):
				input_vector.x += 1
				_animation_player.play("movement")
				$AnimatedSprite2D.flip_h = true
			elif Input.is_action_pressed("move_left"):
				input_vector.x -= 1
				_animation_player.play("movement")
				$AnimatedSprite2D.flip_h = false
			else:
				change_state(States.Idle)
			
			if Input.is_action_just_pressed("jump") and isOnTheGround:
				linear_velocity.y = -jump_power
				change_state(States.Jump)
		
		States.Jump:
			_animation_player.play("jump")
			
			if isOnTheGround:
				change_state(States.Idle)
	
	input_vector = input_vector.normalized()
	
	linear_velocity.x = input_vector.x * move_speed


func change_state(new_state: States):
	state = new_state

	
