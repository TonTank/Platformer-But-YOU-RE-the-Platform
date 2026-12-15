extends Node2D


func _ready() -> void:
	GameManager.plat_holder = self
	for plat: CharacterBody2D in get_children():
		plat.next_plat.connect(set_next_plat)

func set_next_plat(cur_plat: PLR_PLAT)->void:
	var plats: Array[Node] = get_children()
	var next_idx: int = plats.find(cur_plat) + 1
	if next_idx < plats.size():
		var next_plat: PLR_PLAT = plats.get(next_idx)
		next_plat.set_state(PLR_PLAT.STATES.IDLE)
	else:
		print("NO MORE PLATS")

func get_save_plat_states()->void:
	for plat: PLR_PLAT in get_children():
		plat.get_save_state()

func set_save_plat_states()->void:
	for plat: PLR_PLAT in get_children():
		plat.set_save_state()
