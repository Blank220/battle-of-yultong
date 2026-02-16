extends Area2D

class_name HitboxComponent

@export var healthcomponent: HealthComponent


func damage(attack: Attack):
	if healthcomponent:
		healthcomponent.damage(attack)
