extends Area2D

signal pressed
signal released

@onready var button_sprite = $buttonSprite


func _on_body_entered(body):
	button_sprite.frame = 1
	pressed.emit()


func _on_body_exited(body):
	button_sprite.frame = 0
	released.emit()
