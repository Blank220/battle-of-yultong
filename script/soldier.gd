extends Node2D

@export var speed := 500
@export var enemy_scene: PackedScene = load("res://scenes/soldier.tscn")

func _ready() -> void:
	var rng := RandomNumberGenerator.new()
	var width := get_viewport().get_visible_rect().size[0]
	var random_x = rng.randi_range(0,width)
	var random_y = rng.randi_range(-150, 50)
	position = Vector2(random_x,random_y)

func _physics_process(delta: float) -> void:
	position += Vector2(0,1.0) * speed * delta
	
