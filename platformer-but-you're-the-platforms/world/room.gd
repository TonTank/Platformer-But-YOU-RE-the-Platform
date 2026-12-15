extends Area2D

signal room_entered(pos: Vector2)

@export var enable: bool = true
@export var one_time_enter: bool = false

func _on_body_entered(body: Node2D) -> void:
	if !body.dead && enable:
		room_entered.emit(global_position)


func _on_body_exited(_body: Node2D) -> void:
	if one_time_enter:
		set_deferred("monitoring", false)
	set_physics_process(false)
	set_process(false)
