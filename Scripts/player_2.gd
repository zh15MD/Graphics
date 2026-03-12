extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound


const SPEED = 300.0
const JUMP_VELOCITY = -850.0
var remaining_jumps = 2

func _physics_process(delta: float) -> void:
	if velocity.x > 1 or velocity.x < -1 :
		animated_sprite_2d.animation = "Running"
	else:
		animated_sprite_2d.animation = "Idle"
	# Add the gravity.
	if is_on_floor():
		remaining_jumps = 2
	else:
		velocity += get_gravity() * delta 
		if velocity.y < 0:
			animated_sprite_2d.animation = "Jumping"
		elif velocity.y > 0:
			animated_sprite_2d.animation = "Fall"
	

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and remaining_jumps > 0 :
		velocity.y = JUMP_VELOCITY
		remaining_jumps -=1
		jump_sound.play()
		if remaining_jumps == 0:
			animated_sprite_2d.animation ="DoubleJump"

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)


	move_and_slide()
	
	if direction == 1.0 :
		animated_sprite_2d.flip_h = false
	elif direction == -1.0 :
		animated_sprite_2d.flip_h = true
