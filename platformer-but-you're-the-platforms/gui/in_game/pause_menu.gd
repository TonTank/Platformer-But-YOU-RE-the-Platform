extends Control

@onready var options: VBoxContainer = $options
@onready var settings: Control = $settings
@onready var backround: ColorRect = $backround
@onready var levels: Control = $levels

enum MENU {PAUSE, SETTINGS, LEVELS}

var cur_menu: MENU = MENU.PAUSE

func _ready() -> void:
	get_tree().paused = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		pause()

func _on_continue_pressed() -> void:
	pause()


func _on_settings_pressed() -> void:
	cur_menu = MENU.SETTINGS
	options.hide()
	settings.show()


func _on_quit_pressed() -> void:
	get_tree().quit()
	JavaScriptBridge.eval("window.close()")

func pause()->void:
	if !get_tree().paused:
		get_tree().paused = true
		show()
		options.show()
		backround.show()
	else:
		if cur_menu == MENU.PAUSE:
			options.hide()
			backround.hide()
			get_tree().paused = false
		elif cur_menu != MENU.PAUSE:
			if cur_menu == MENU.LEVELS:
				get_tree().paused = false
			cur_menu = MENU.PAUSE
			levels.hide()
			settings.hide()
			options.show()
			backround.show()


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func _on_levels_pressed() -> void:
	cur_menu = MENU.LEVELS
	options.hide()
	levels.show()
