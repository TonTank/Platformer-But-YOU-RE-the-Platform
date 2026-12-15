extends RigidBody2D

@export var kill_force: Vector2 = Vector2(-600,-800)

@onready var kill_part: GPUParticles2D = $kill_part
@onready var head_hit_sfx: AudioStreamPlayer2D = $head_hit_sfx
@onready var despawn_timer: Timer = $despawn_timer

func _ready() -> void:
	kill_part.emitting = true
	var random_dir: int = [1, -1].pick_random()
	var rng_mult: float = randf_range(1.0, 1.5)
	var impulse_vector: Vector2 = Vector2(kill_force.x * random_dir * rng_mult, kill_force.y * rng_mult)
	apply_central_impulse.call_deferred(impulse_vector)
	despawn_timer.start()


func _on_body_entered(_body: Node) -> void:
	head_hit_sfx.play()


func _on_despawn_timer_timeout() -> void:
	queue_free()
