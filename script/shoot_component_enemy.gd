extends Node

class_name ShootComponentEnemy

@export var bullet_scene: PackedScene
@export var speed:= 200
@export var muzzle: Marker2D
@export var sound: AudioStreamPlayer2D

@onready var muzzle_anim: AnimatedSprite2D = $"../body/muzzle"
@onready var body: AnimatedSprite2D = $"../body"

func _ready() -> void:
	body.play("idle")
	muzzle_anim.animation_finished.connect(on_muzzle_anim_finished)
	
func _on_timer_timeout() -> void:
	var bullet = bullet_scene.instantiate()
	bullet.position = muzzle.global_position
	$"../Bullets".add_child(bullet)
	
	shoot()

func shoot():
	muzzle_anim.visible = true
	muzzle_anim.play("shoot")
	sound.play()
	
func on_muzzle_anim_finished():
	muzzle_anim.visible = false
	
