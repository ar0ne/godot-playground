extends Area2D

@export var speed := 400
@export var rotation_speed := 1.5

func _process(delta: float) -> void:
	
	if Input.is_action_pressed("left"):
		rotation -= rotation_speed * delta
	if Input.is_action_pressed("right"):
		rotation += rotation_speed * delta
	
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("up"):
		velocity = Vector2(speed * sin(rotation), -speed * cos(rotation))

	position += velocity * delta
