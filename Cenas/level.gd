extends Node2D
var meteoro: PackedScene = load("res://Objetos/Meteoro/meteoro.tscn")
var tiro: PackedScene = load("res://Objetos/Tiro/tiro.tscn")

@export var vida: int = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.pontuacao = 0
	get_tree().call_group('ui', 'mudar_vida', vida)
	get_tree().call_group('ui', 'mudar_pontuacao', Global.pontuacao)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var meteo = meteoro.instantiate() 
	$Meteoros.add_child(meteo)
	meteo.connect("bateu", _on_meteoro_bateu)
	
func _on_meteoro_bateu():
	vida -= 1
	get_tree().call_group('ui', 'mudar_vida', vida)
	if(vida <= 0):
		get_tree().change_scene_to_file("res://Cenas/fim_jogo.tscn")

func _on_jogador_laser(pos) -> void:
	var laser = tiro.instantiate()
	$Tiros.add_child(laser)
	laser.position = pos
