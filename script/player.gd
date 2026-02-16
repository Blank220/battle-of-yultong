extends CharacterBody2D

@export var speed:= 400
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left","move_right",
	"move_up","move_down")
	
	velocity = direction * speed
	
	if velocity.length() > 0:
		move_sound()
	else:
		audio_stream_player_2d.stop()
	
	move_and_slide()
	
func move_sound():
	if not audio_stream_player_2d.playing:
		audio_stream_player_2d.play()

	
	
