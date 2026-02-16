extends Node2D

@export var enemy_scene : PackedScene = load("res://scenes/soldier.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	%Label.text = "Score: " + str(GameManager.total_score)
