extends CharacterBody2D

func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())

const SPEED = 505.0
const MIN_JUMP = -600.0
const MAX_JUMP = -1400.0
const CHARGE_RATE = 20
var jump_height = MIN_JUMP
@onready var slime: Sprite2D = $Sprite2D

func _physics_process(delta):
	# Check if we have authority over this player
	if not is_multiplayer_authority():
		return
	
	# Jumping logic
	if not is_on_floor():
		velocity += get_gravity() * delta
		move_and_slide()
	if Input.is_action_pressed("up") and is_on_floor():
		if(jump_height>MAX_JUMP):
			slime.frame=1
			jump_height -= CHARGE_RATE
		if(jump_height==MAX_JUMP):
			slime.frame=2
	if Input.is_action_just_released("up") and is_on_floor():
		velocity.y = jump_height
		jump_height = MIN_JUMP
		slime.frame = 0
	
	# directional movement
	var direction = Input.get_axis("left", "right")
	if direction != 0:
		slime.flip_h = direction > 0
	velocity.x = direction * SPEED
	
	move_and_slide()
