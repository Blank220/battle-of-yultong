extends Node2D

@export var speed := 500
@export var attack_damage := 10
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	position.y -= speed * delta
	animated_sprite_2d.play("travel")
	
	

func _on_area_entered(area: Area2D) -> void:
	if area.has_method("damage"):
		var attack = Attack.new()
		attack.attack_damage = attack_damage
		
		attack.attacker = self
		area.damage(attack)
	queue_free()
