extends Node
class_name ShootComponent

@export var bullet_scene : PackedScene
@export var shooter : Marker2D
@export var body_anim: AnimatedSprite2D
@export var muzzle: AnimatedSprite2D
@export var sound: AudioStreamPlayer2D

func _ready() -> void:
	body_anim.play("idle")
	muzzle.animation_finished.connect(on_muzzle_anim_finished)
	
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("fire"):
		var bullet = bullet_scene.instantiate()
		bullet.position = shooter.global_position
		add_child(bullet)
		
		play_shoot()

func play_shoot():
	muzzle.visible = true
	muzzle.play("shoot")
	sound.play()

func on_muzzle_anim_finished():
	muzzle.visible = false
		
