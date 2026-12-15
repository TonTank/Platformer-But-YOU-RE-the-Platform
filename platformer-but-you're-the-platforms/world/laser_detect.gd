extends Area2D

@export var lasers: Array[Area2D]


func _on_body_entered(_body: Node2D) -> void:
	for laser: Area2D in lasers:
		laser.flicker()
