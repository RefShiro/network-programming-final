extends Area2D

@onready var sprite_2d = $Sprite2D
@onready var label = $Label

func _on_body_entered(body):
	sprite_2d.visible = false
	label.visible = true
	
