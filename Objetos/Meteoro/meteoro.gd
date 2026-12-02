extends Area2D
var rng:= RandomNumberGenerator.new()
var velocidade: int
var rotacao: int
var direcao_x: float

signal bateu

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var comprimento = get_viewport().get_visible_rect().size[0]
	var X_rng = rng.randi_range(0, comprimento)
	var Y_rng = rng.randi_range(-150, -50)
	position = Vector2(X_rng, Y_rng)
	
	velocidade = rng.randi_range(200, 500)
	direcao_x = rng.randf_range(-1, 1)
	rotacao = rng.randi_range(40, 100)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += Vector2(direcao_x, 1.0) * velocidade * delta
	rotation_degrees = rotacao * delta


func _on_body_entered(body: Node2D) -> void:
	bateu.emit()



func _on_area_entered(area: Area2D) -> void:
	Global.pontuacao +=1
	get_tree().call_group('ui', "mudar_pontuacao", Global.pontuacao)
	area.queue_free()
	queue_free()
