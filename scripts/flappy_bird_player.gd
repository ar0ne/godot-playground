extends RigidBody2D

@export var impulse := 70

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if Input.is_action_pressed("space"):
		state.apply_central_impulse( Vector2(0 , -impulse))
