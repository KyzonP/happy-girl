extends Node2D

@onready var player = get_node("Player")
@onready var pipe = get_node("Pipe")

@onready var scoreTracker = get_node("Score")
@onready var highScoreTracker = get_node("HighScore")
@onready var gameOver = get_node("GameOver")
@onready var newRecord = get_node("NewRecord")
@onready var restart = get_node("Restart")

@onready var gainPoint = get_node("GainPoint")
@onready var deathSound = get_node("DeathSound")

@onready var back = get_node("Background")

var gameActive = true

var score = 0
var highScore = 0

func game_over(body):
	### Sound Effect ###
	if !deathSound.playing:
		deathSound.playing = true
		
	### ANIMATION ###
	pauseAnim()
	
	### Freeze Game ###
	pipe.speed = 0
	player.freeze = true
	
	gameActive = false
	
	### Bring up Game Over UI ###
	scoreTracker.visible = false
	gameOver.text = "[center]Game Over! Score: " + str(score) + "[/center]"
	gameOver.visible = true
	restart.visible = true
	
	if score > highScore:
		highScore = score
		
		newRecord.visible = true
		
	highScoreTracker.text = "[center]High Score: " + str(highScore) + "[/center]"
	
func game_start(body = null):
	### ANIMATION ###
	restartAnim()
	
	### Restart game ###
	pipe.speed = 200
	pipe.position = Vector2(200,0)
	
	
	player.global_position = Vector2.ZERO
	player.linear_velocity = Vector2.ZERO
	
	player.ResetPos()
	
	player.freeze = false
	
	### Hide Game Over UI ###
	score = 0
	updateScore()
	
	scoreTracker.visible = true
	gameOver.visible = false
	restart.visible = false
	newRecord.visible = false
	
	gameActive = true
	
func _input(event):
	if !gameActive:
		if event.is_action_pressed("Restart"):
			game_start()
			
func add_point(body):
	score = score + 1
	gainPoint.playing = true
	updateScore()

func updateScore():
	scoreTracker.text = "[center]Score: " + str(score) + "[/center]"
	
func pauseAnim():
	### Pause Background ###
	for layer in back.get_children():
		if layer.has_method("pause"):
			layer.pause()
	
func restartAnim():
	### Restart animations ###
	for layer in back.get_children():
		if layer.has_method("restart"):
			layer.restart()
