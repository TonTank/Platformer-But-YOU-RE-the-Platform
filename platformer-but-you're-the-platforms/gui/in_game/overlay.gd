extends Control

@onready var reset_butt: TextureButton = $options_mar/reset_butt


func _on_reset_butt_pressed() -> void:
	GameManager.respawn_player()
