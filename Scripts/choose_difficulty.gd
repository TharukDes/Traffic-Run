extends CanvasLayer
@onready var intro_screen: CanvasLayer = $"../IntroScreen"
@onready var traffic_spawner: Node3D = $"../TrafficSpawner"
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false



func _on_easy_button_pressed() -> void:
	audio_stream_player.play()
	traffic_spawner.spawnTime = 1.0
	traffic_spawner.spawn_loop()
	visible = false
	get_tree().paused = false

func _on_hard_button_pressed() -> void:
	audio_stream_player.play()
	traffic_spawner.spawnTime = 0.35
	traffic_spawner.spawn_loop()
	visible = false
	get_tree().paused = false

func _on_mid_button_pressed() -> void:
	audio_stream_player.play()
	traffic_spawner.spawnTime = 0.75
	traffic_spawner.spawn_loop()
	visible = false
	get_tree().paused = false
