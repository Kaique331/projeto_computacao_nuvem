extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CenterContainer/VBoxContainer/Pontos.text = "Pontos: "+ str(Global.pontuacao)
	$Voltar.pressed.connect(_on_press_voltar)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_press_voltar():
	get_tree().change_scene_to_file("res://Cenas/menu_inicial.tscn")
