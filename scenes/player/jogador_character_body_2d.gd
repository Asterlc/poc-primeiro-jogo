extends CharacterBody2D


var player_move_speed: float = 400.0
var movement_direction: Vector2 = Vector2(0,0)


func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	move_player()

func move_player() -> void:
	if Input.is_action_pressed("mv_right"):
		movement_direction.x = 1
	elif Input.is_action_pressed("mv_left"):
		movement_direction.x = -1
	else: 
		movement_direction.x = 0
	
	if Input.is_action_pressed("mv_up"):
		movement_direction.y = -1
	elif Input.is_action_pressed("mv_down"):
		movement_direction.y = 1
	else: 
		movement_direction.y = 0
		
	velocity = movement_direction.normalized() * player_move_speed
	move_and_slide() #Devido ao characterBody2D
