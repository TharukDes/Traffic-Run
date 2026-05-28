extends CharacterBody3D

var lane := 0 #lane 0 is the middle lane, -1 is left lane and 1 is right lane
var laneWidth := 1.8
var speed := 5 #controls how fast the car moves into the other lane
@onready var end_screen: CanvasLayer = $"../../EndScreen"



func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_left"):
		lane -= 1
	if Input.is_action_just_pressed("ui_right"):
		lane += 1
		
	lane = clamp(lane, -1, 1) #clamp makes it so that the car will never go beyond lanes -1 and 1
	var targetX = lane * laneWidth
	position.x = lerp(position.x, targetX, speed * delta) #lerp makes the car move smoothly


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemy"):
		end_screen.visible = true
		end_screen.show_score()
		get_tree().paused = true
		
		
