extends CanvasLayer
var playButtonPressed: bool = false
@onready var choose_difficulty: CanvasLayer = $"../ChooseDifficulty"
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().paused = true
	visible = true

func _on_play_button_pressed() -> void:
	audio_stream_player.play()
	visible = false
	playButtonPressed = true
	choose_difficulty.visible = true
	
	
func _on_quit_button_pressed() -> void:
	get_tree().quit()
	
func isPlayPressed() -> bool:
	return playButtonPressed
