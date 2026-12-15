extends Area2D

signal win(num: int)

@export var lv: int

func _on_body_entered(_body: Node2D) -> void:
	win.emit(lv)
