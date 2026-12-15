extends CharacterBody2D

const TUBBY_HEAD = preload("uid://cv683in4voqpl")

@export_enum("LEFT", "RIGHT")var rot = "RIGHT"
@export var switch_rot_on_start: bool = false
@export var spawn_head: bool = true
@export var speed: float = 80
@export var jump_strength: float = 500
@export var floor_rcast_pos: float = 9
@export var move: bool = true

@onready var floor_rcast: RayCast2D = $floor_rcast
@onready var anim: AnimatedSprite2D = $anim
@onready var jump_sfx: AudioStreamPlayer2D = $jump_sfx
@onready var sizzle_sxf: AudioStreamPlayer2D = $sizzle_sxf

var gravity: float = ProjectSettings.get("physics/2d/default_gravity")
var save_state: Dictionary
var last_floor_rcast_col: Object
var prev_plat: PLR_PLAT
var dead: bool = false
var can_move: bool = true

func _ready() -> void:
	GameManager.tubby = self
	if switch_rot_on_start:
		switch_rot()

func _physics_process(delta: float) -> void:
	if can_move:
		movement(delta)

func movement(delta:float)->void:
	if is_on_wall():
		switch_rot()
	
	if move:
		var dir: float = 1 if rot == "RIGHT" else -1
		velocity.x = speed * dir
	
	if !is_on_floor():
		velocity.y += gravity * delta
	if !floor_rcast.is_colliding() && is_on_floor():
		jump()
	elif floor_rcast.is_colliding() && is_on_floor():
		last_floor_rcast_col = floor_rcast.get_collider()
		if last_floor_rcast_col is PLR_PLAT && !prev_plat:
			prev_plat = last_floor_rcast_col
	
	if prev_plat:
		if last_floor_rcast_col != prev_plat || !floor_rcast.is_colliding():
			set_prev_plat()
	
	move_and_slide()

func set_prev_plat()->void:
	prev_plat.sleep()
	prev_plat = null

func switch_rot()->void:
	if rot =="RIGHT":
		rot = "LEFT"
		anim.flip_h = true
		floor_rcast.position.x = -floor_rcast_pos
	else:
		rot = "RIGHT"
		anim.flip_h = false
		floor_rcast.position.x = floor_rcast_pos

func jump()->void:
	velocity.y = -jump_strength
	jump_sfx.play()


func _on_hitbox_body_entered(_body: Node2D) -> void:
	die()

func die()->void:
	if !dead:
		dead = true
		sizzle_sxf.play()
		hide()
		if spawn_head:
			spawn_tubby_head()


func spawn_tubby_head()->void:
	var new_head: RigidBody2D = TUBBY_HEAD.instantiate()
	new_head.global_position = global_position
	get_parent().add_child.call_deferred(new_head)

func get_save_state():
	save_state = {"global_position": global_position, "velocity:x": velocity.x,
	 "rot": rot, "last_floor_rcast_col": last_floor_rcast_col, "prev_plat": prev_plat}

func set_save_state()->void:
	can_move = false
	prev_plat = save_state["prev_plat"]
	last_floor_rcast_col = save_state["last_floor_rcast_col"]
	velocity.y = 0
	dead = false
	global_position = save_state["global_position"]
	velocity.x = save_state["velocity:x"]
	show()
	if rot != save_state["rot"]:
		switch_rot()
	await get_tree().create_timer(0.1).timeout
	can_move =true


func _on_onscreen_screen_exited() -> void:
	if velocity.y > 0:
		die()
