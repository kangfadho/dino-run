extends CharacterBody2D
class_name Dino


const GRAVITY: int = 4200
const JUMP_SPEED: int = -1800

# ---- STATE INTERNAL (encapsulasi) ----
var _is_game_running: bool = false

func _physics_process(delta: float) -> void:
	velocity.y += GRAVITY * delta

	if is_on_floor():
		if not _is_game_running:
			$AnimatedSprite2D.play("idle")
		else:
			$RunCol.disabled = false

			if Input.is_action_just_pressed("ui_accept"):
				velocity.y = JUMP_SPEED
			elif Input.is_action_pressed("ui_down"):
				$AnimatedSprite2D.play("duck")
				$RunCol.disabled = true
			else:
				$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("jump")

	move_and_slide()
					
func start_running() ->void:
	_is_game_running = true
	
func stop_running() -> void:
	_is_game_running = false
	$AnimatedSprite2D.play("idle") # Paksa animasi berhenti  saat mati
	
func get_running_status() ->bool:
	return _is_game_running
	


	
