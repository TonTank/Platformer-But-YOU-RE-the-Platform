extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var enable: bool = true

func _on_body_entered(_body: Node2D) -> void:
	if enable:
		GameManager.set_checkpoint(global_position)
		enable = false
		animation_player.play("activate")
