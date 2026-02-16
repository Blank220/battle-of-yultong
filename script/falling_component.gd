extends Node

@export var speed := 500

func _physics_process(delta: float) -> void:
	$"..".position += Vector2(0,1.0) * speed * delta
