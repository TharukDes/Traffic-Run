extends Node3D

@export var worldSpeed:= 5.0
@export var roadLength:= 20

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.z += worldSpeed*delta
	if position.z > roadLength:
		position.z -= roadLength*2
