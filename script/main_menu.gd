extends Control


@onready var start: Button = $CanvasLayer/VBoxContainer2/Start
@onready var about_dev: Button = $"CanvasLayer/VBoxContainer2/About Dev"
@onready var exit: Button = $CanvasLayer/VBoxContainer2/Exit


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/world.tscn")

func _on_exit_pressed() -> void:
	get_tree().quit()
