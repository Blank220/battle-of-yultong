extends Area2D
class_name ContactDamageComponent

@export var damage:= 2


func _on_area_entered(area: Area2D) -> void:
	var health = area.get_node_or_null("HealthComponent")
	if health == null:
		health = area.get_parent().get_node_or_null("HealthComponent")
		
	if health:
		var attack = Attack.new()
		attack.attack_damage = damage
		attack.attacker = get_parent()
		health.damage(attack)
		
		
