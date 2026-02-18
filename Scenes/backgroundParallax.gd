extends Sprite2D

@export var baseSpeed = 0
var speed = baseSpeed

func setSpeed(newSpeed):
	speed = newSpeed
	
func resetSpeed():
	speed = baseSpeed

func _physics_process(delta):
	global_position.x -= speed * delta
	
	if position.x < -360:
		reset_position()
	
func reset_position():
	position.x = 360
