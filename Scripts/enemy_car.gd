extends Node3D

@export var worldSpeed:= 5.0
@export var trafficSpeed:= 2.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.z += (worldSpeed - trafficSpeed) * delta
	if position.z > 9:
		queue_free()
	
	
