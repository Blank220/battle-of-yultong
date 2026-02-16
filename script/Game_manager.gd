extends Node

var total_score: int = 0

func add_score(amount: int):
	total_score += amount
	print(total_score)

func reset_score():
	total_score = 0
	
func play_death_sound(stream: AudioStream, position: Vector2):
	var player = AudioStreamPlayer2D.new()
	add_child(player)
	player.stream = stream
	player.global_position = position
	player.play()
	# Automatically delete the player when the sound finishes
	player.finished.connect(player.queue_free)
