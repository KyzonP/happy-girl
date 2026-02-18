extends RigidBody2D

func _input(event):
	if event.is_action_pressed("Jump"):
		Jump()

func Jump():
	if !freeze:
		linear_velocity = Vector2.ZERO
		
		var velocity := Vector2.ZERO
		velocity.y = -450

		apply_central_impulse(velocity)
		
		get_node("Sprite2D").frame = 0
		get_node("Sprite2D").play("default")

func ResetPos():
	PhysicsServer2D.body_set_state(
	get_rid(),
	PhysicsServer2D.BODY_STATE_TRANSFORM,
	Transform2D.IDENTITY.translated(Vector2(0.0, 0.0))
	)
