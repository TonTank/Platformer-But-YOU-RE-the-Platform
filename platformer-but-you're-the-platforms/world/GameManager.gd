extends Node

var current_checkpoint_position: Vector2 = Vector2.ZERO
var tubby: CharacterBody2D
var plat_holder: Node2D
var cam: Camera2D

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("reset") && !get_tree().paused:
		respawn_player()

func set_checkpoint(pos: Vector2) -> void:
	current_checkpoint_position = pos
	plat_holder.get_save_plat_states()
	cam.get_save_state()
	tubby.get_save_state()

func respawn_player() -> void:
	if tubby:
		if current_checkpoint_position != Vector2.ZERO:
			plat_holder.set_save_plat_states()
			cam.set_save_state()
			tubby.set_save_state()
		else:
			get_tree().reload_current_scene()
	else:
		print("NO TUBBY")
