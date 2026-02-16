extends Node
class_name HealthComponent

@export var max_health:= 10
@export var points:= 10
@export var sound: AudioStreamPlayer2D

var last_attacker: Node
var current_health : int

func _ready() -> void:
	current_health = max_health

func damage(attack: Attack):
	last_attacker = attack.attacker
	current_health -= attack.attack_damage
	
	if current_health <= 0:
		# SAFETY CHECK: Only play sound if 'sound' node exists and has a file
		if sound and sound.stream:
			GameManager.play_death_sound(sound.stream, get_parent().global_position)
		
		die()
	
func die():
	print(last_attacker)
	if get_parent().is_in_group("Player"):
		var ui = get_tree().current_scene.find_child("GameOver")
		if ui: # Safety check for UI
			ui.setup_gameover()
	else:
		if last_attacker and last_attacker.is_in_group("Player"):
			GameManager.total_score += points
		get_parent().queue_free()
