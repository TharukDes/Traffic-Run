extends Node3D

@export var enemyCarScene: PackedScene
@export var spawnTime:= 1.0
var lanes = [-1, 0, 1]

func spawn_loop():
	while true:
		spawn_enemy()
		await get_tree().create_timer(spawnTime).timeout

func spawn_enemy():
	var enemy = enemyCarScene.instantiate()
	var lane = lanes.pick_random()
	enemy.position = Vector3(lane, 0.22, -1)
	
	get_parent().add_child(enemy)
