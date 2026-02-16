extends CanvasLayer

@onready var score: Label = $Stats/Score

func _ready() -> void:
	$".".visible = false

func setup_gameover():
	score.text = "Score: " + str(GameManager.total_score)
	visible = true
	get_tree().paused = true
	

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	GameManager.reset_score()

func _on_exit_pressed() -> void:
	get_tree().quit()
