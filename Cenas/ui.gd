extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func mudar_vida(quant):
	$MarginContainer2/vida.text = "Vida: "+ str(quant)

func mudar_pontuacao(valor):
	$MarginContainer/pontuacao.text = "Pontuação: "+ str(valor)
