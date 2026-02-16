extends Node2D

@export var enemy_scene: Array[PackedScene] = []

func _ready() -> void:
	pass


func _on_timer_timeout() -> void:
	var random_index = randi() % enemy_scene.size()
	var selected_scene = enemy_scene[random_index]
	
	var enemy = selected_scene.instantiate()
	var width = get_viewport().get_visible_rect().size.x
	
	var random_x = randf_range(0, width)
	var random_y = randf_range(-150, -50)
	
	enemy.global_position = Vector2(random_x, random_y)
	
	get_tree().current_scene.add_child(enemy)
