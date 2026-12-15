extends CharacterBody2D
class_name PLR_PLAT

@export_enum("GRASS", "CLOUD")var type: String = "GRASS"
@export var speed: float = 106
@export var state: STATES = STATES.SLEEP

@onready var anim: AnimatedSprite2D = $anim
@onready var cloud: Sprite2D = $cloud
@onready var grass: Sprite2D = $grass
@onready var state_label: Label = $state_label
@onready var pop_sfx: AudioStreamPlayer2D = $pop_sfx
@onready var eye_open_sfx: AudioStreamPlayer2D = $eye_open_sfx
@onready var eye_close_sfx: AudioStreamPlayer2D = $eye_close_sfx

var target_keys: Array[Key] = [KEY_A, KEY_S, KEY_D, KEY_W]
var on_screen: bool = false
var save_state: Dictionary
var disapeared: bool = false

enum STATES {IDLE, AWAKE, SLEEP}

signal next_plat(cur_plat: PLR_PLAT)

const plr_plat_layer: int = 3

func _ready() -> void:
	setup_type()

func _physics_process(_delta: float) -> void:
	state_label.text = str(STATES.keys()[state])
	if state == STATES.AWAKE:
		movement()

func _input(event: InputEvent) -> void:
	if event is InputEventKey && event.pressed && !event.is_echo() && state == STATES.IDLE:
		if event.keycode in target_keys:
			if event.keycode in target_keys:
				awake()
	if event.is_action_pressed("disapear") && state == STATES.AWAKE && type == "CLOUD":
		disapear()

func movement()->void:
	var dir: float = Input.get_axis("left", "right")
	
	velocity.x = dir * speed
	
	move_and_slide()

func awake()->void:
	state = STATES.AWAKE
	anim.play("awake")
	eye_open_sfx.play()

func sleep()->void:
	state = STATES.SLEEP
	anim.play("sleep")
	eye_close_sfx.play()
	next_plat.emit(self)

func set_state(new_state: STATES)->void:
	if new_state != state:
		match new_state:
			STATES.IDLE:
				state = STATES.IDLE
				anim.play("idle")
			STATES.AWAKE:
				awake()
			STATES.SLEEP:
				state = STATES.SLEEP
				anim.play("idle")

func get_save_state():
	save_state = {"global_position": global_position, "state": state}

func set_save_state()->void:
	global_position = save_state["global_position"]
	#state = save_state["state"]
	set_state(save_state["state"])

func deactivate()->void:
	pass


func _on_on_screen_screen_entered() -> void:
	on_screen = true


func _on_on_screen_screen_exited() -> void:
	deactivate()

func setup_type()->void:
	if type != "GRASS":
		grass.hide()
		cloud.show()

func disapear()->void:
	if !disapeared:
		disapeared = true
		cloud.self_modulate.a *= 0.5
		set_collision_layer_value(plr_plat_layer, false)
		pop_sfx.play()
		await get_tree().create_timer(0.5).timeout
		disapeared = false
		cloud.self_modulate.a *= 2
		set_collision_layer_value(plr_plat_layer, true)
