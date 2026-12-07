extends AnimationPlayer

@onready var animation_player = $"."

func _on_button_pressed() -> void:
	animation_player.play("elevate")
	
func _on_button_released() -> void:
	animation_player.play("deelevate")
