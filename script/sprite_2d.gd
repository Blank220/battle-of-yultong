extends Sprite2D

@export var scroll_speed := 50.0

func _process(delta: float) -> void:
	# This moves the "view" of the texture, not the node itself
	region_rect.position.y -= scroll_speed * delta
