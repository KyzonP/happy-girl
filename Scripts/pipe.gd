extends Area2D

@export var speed = 200

var rng = RandomNumberGenerator.new()

func _physics_process(delta):
	position.x -= speed * delta
	
	if position.x < -200:
		reset_position()
	
func reset_position():
	position.x = 200
	
	#Random Y between -150 and 150
	var y_position = rng.randf_range(-150.0, 150.0)
	position.y = y_position
