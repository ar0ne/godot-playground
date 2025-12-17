extends Node2D

@export var speed := 400
@export var offset := 10  # length when to stop the movement to target
@onready var target_position: Vector2 = Vector2.ZERO

func _input(event):
	if event is InputEventMouseButton:
		target_position = event.position

func _process(delta: float) -> void:
	var velocity = Vector2.ZERO
	if (target_position - position).length() > offset:
		velocity = (target_position - position).normalized() * speed
		
	position += velocity * delta
