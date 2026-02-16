extends Node

@export var speed:= 400
@export var player:= CharacterBody2D

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left","move_right",
	"move_up","move_down")
	if direction.x > 0:
		player.position += speed * direction * delta
	elif direction.x < 0:
		player.position += speed * direction * delta
	elif direction.y > 0:
		player.position += speed * direction * delta
	elif direction.y < 0:
		player.position += speed * direction * delta
	
	
	
	
	
	
	
