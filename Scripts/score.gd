extends CanvasLayer
@onready var time: Label = $Time
var score: float = 0.0

func _process(delta: float) -> void:
	score += delta
	time.text = "Score: " + str(int(score)) + "s"

func get_time() -> float:
	return score
