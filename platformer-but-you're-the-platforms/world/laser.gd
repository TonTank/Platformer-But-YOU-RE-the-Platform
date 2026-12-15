extends Area2D

@onready var anim_sprite: AnimatedSprite2D = $anim_sprite
@onready var fire_timer: Timer = $fire_timer
@onready var fire_sfx: AudioStreamPlayer = $fire_sfx
@onready var off_timer: Timer = $off_timer


func flicker()->void:
	show()
	anim_sprite.play("flicker")
	fire_timer.start()

func _on_fire_timer_timeout() -> void:
	fire()

func fire()->void:
	fire_sfx.play()
	anim_sprite.play("fire")
	set_deferred("monitoring", true)
	off_timer.start()


func _on_off_timer_timeout() -> void:
	hide()
	set_deferred("monitoring", false)


func _on_body_entered(body: Node2D) -> void:
	body.die()
