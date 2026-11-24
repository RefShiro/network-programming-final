extends CharacterBody2D

func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())

const SPEED = 500.0

func _physics_process(delta):
	# Check if we have authority over this player
	if not is_multiplayer_authority():
		return
		
	velocity = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") * SPEED

	move_and_slide()
