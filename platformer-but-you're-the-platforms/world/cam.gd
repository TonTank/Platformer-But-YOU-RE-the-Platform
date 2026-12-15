extends Camera2D

@export var tubby: CharacterBody2D
@export var rooms: Node2D

@onready var can_move_timer: Timer = $can_move_timer

var can_move:bool = true
var save_state: Dictionary

func _ready() -> void:
	GameManager.cam = self
	for room in rooms.get_children():
		room.room_entered.connect(set_pos)

func set_pos(pos: Vector2)->void:
	global_position = pos

func get_save_state()->void:
	save_state = {"global_position": global_position}

func set_save_state()->void:
	global_position = save_state["global_position"]
