extends CharacterBody2D

@onready var sprite_2d = $AnimatedSprite2D

const SPEED = 200.0

func _physics_process(delta):
	#Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	#Get Left & Right
	var direction = Input.get_axis("left", "right")
	
	#Animation Handling
	if Input.is_action_just_pressed("left"):
		sprite_2d.play("walking")
	elif Input.is_action_just_pressed("right"):
		sprite_2d.play("walking")

	#Flippity Flip
	if direction > 0:
		sprite_2d.flip_h = false
	elif direction < 0:
		sprite_2d.flip_h = true
	elif direction == 0:
		#idle animation
		sprite_2d.play("idle")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
