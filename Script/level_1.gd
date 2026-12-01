extends Node

var speed: float = 300.0
var game_running: bool = false

@onready var dino: Dino = $Dino


func _ready() -> void:
	$HUD/Start_Label.show()
	new_game()


func new_game() -> void:
	game_running = false
	dino.stop_running()
	dino.position = Vector2(150, 485)
	dino.velocity = Vector2(0, 0)
	$Camera2D.position = Vector2(576, 324)
	$HUD/Start_Label.show()


func _process(delta: float) -> void:
	if game_running:
		dino.position.x += speed * delta
		$Camera2D.position.x += speed * delta
	else:
		if Input.is_action_just_pressed("ui_accept"):
			game_running = true
			dino.start_running()
			$HUD/Start_Label.hide()


func game_over() -> void:
	game_running = false
	dino.stop_running()
	print("Game Over")
