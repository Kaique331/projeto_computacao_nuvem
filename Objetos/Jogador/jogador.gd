extends CharacterBody2D
@export var velocidade: int = 300;

var posicao
var atirar: bool = true

signal laser(pos)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	posicao = Vector2(10, -50)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direcao = Input.get_vector("esquerda", "direita", "cima", "baixo")
	velocity += direcao * velocidade * delta
	move_and_slide()
	
	if Input.is_action_pressed("mouse_esquerdo") and atirar:
		laser.emit($InicioLaser.global_position)
		atirar = false
		$TimerLaser.start()


func _on_timer_laser_timeout() -> void:
	atirar = true
