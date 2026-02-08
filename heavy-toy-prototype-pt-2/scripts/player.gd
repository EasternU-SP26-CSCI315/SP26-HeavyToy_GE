extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var walking_sound: AudioStreamPlayer2D = $walking_sound
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2
@onready var dust_particles: GPUParticles2D = $DustParticles




var was_on_floor = true
const SPEED = 400.0
const JUMP_VELOCITY = -800.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	# add animation
	if velocity.x > 1 or velocity.x <-1 :
		animated_sprite_2d.animation = "moving"
		
		if is_on_floor():
			if not walking_sound.playing:
				walking_sound.play()
		
	else: 
		animated_sprite_2d.animation = "idle"
	
		if walking_sound.playing:
			walking_sound.stop()
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		audio_stream_player_2d.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)


	move_and_slide()



# Landing detection
	if not was_on_floor and is_on_floor():
		audio_stream_player_2d_2.play()
		
	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	elif direction == -1.0:
		animated_sprite_2d.flip_h = true
	
	was_on_floor = is_on_floor()
