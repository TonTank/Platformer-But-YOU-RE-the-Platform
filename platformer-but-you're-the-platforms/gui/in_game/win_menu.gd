extends Control

var lv: int

func win()->void:
	get_tree().paused = true
	show()


func _on_nextlevel_pressed() -> void:
	if lv == 1:
		get_tree().change_scene_to_file("res://levels/lv_2.tscn")
	elif lv == 2:
		get_tree().change_scene_to_file("res://levels/lv_3.tscn")
	else:
		get_tree().change_scene_to_file("res://levels/lv_1.tscn")


func _on_playagain_pressed() -> void:
	get_tree().reload_current_scene()


func _on_win_area_win(num: int) -> void:
	lv= num
	win()
