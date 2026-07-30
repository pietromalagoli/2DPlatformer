extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -300.0
var is_dead = false		# flag for whether the player is alive or dead
var dj_unlocked = false		# double jump locked/unlocked
var used_dj = true			# variable for tracking if double jump has already been used
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $Jump_sound
@onready var death_sound: AudioStreamPlayer2D = $Death_sound
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if not is_dead:
		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			jump_sound.playing = true
			used_dj = false
			velocity.y = JUMP_VELOCITY
		
		# Double jump
		if Input.is_action_just_pressed("jump") and not is_on_floor() and not used_dj and dj_unlocked:
			jump_sound.playing = true
			velocity.y = JUMP_VELOCITY
			used_dj = true
		
		# Get the input directin: 0, -1, 1
		var direction := Input.get_axis("move_left", "move_right") 
			
		# Play animation
		if is_on_floor():
			if not direction: 
				animated_sprite.play('idle')
			else:
				animated_sprite.play('run')
		else:
			animated_sprite.play('jump')
			
		# Move in the given direction
		if direction:	
			animated_sprite.flip_h = direction < 0	# I added this line for flipping the sprite with the direction
			velocity.x = direction * SPEED
		else:	# Decelerate
			velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
func take_damage():
	is_dead = true
	animated_sprite.play('hurt')
	collision_shape_2d.queue_free()


func _on_power_up_body_entered(body: Node2D) -> void:
	dj_unlocked = true
