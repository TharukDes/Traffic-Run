extends CanvasLayer
@onready var score: CanvasLayer = $"../Score"
@onready var score_text: Label = $CenterContainer/PanelContainer/VBoxContainer/ScoreText
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false

func show_score() -> void:
	visible = true
	var time1: float = score.get_time()
	score_text.text = "Score: " + str(int(time1))
	
func _on_retry_button_pressed() -> void:
	audio_stream_player.play()
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_quit_button_pressed() -> void:
	get_tree().quit()
