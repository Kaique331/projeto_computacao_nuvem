extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CenterContainer/VBoxContainer/Jogar.pressed.connect(_on_pressed_jogar)
	$CenterContainer/VBoxContainer/Tutorial.pressed.connect(_on_pressed_tutorial)
	$CenterContainer/VBoxContainer/Teste.pressed.connect(_on_pressed_teste)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_pressed_jogar():
	get_tree().change_scene_to_file("res://Cenas/level.tscn")
	
func _on_pressed_tutorial():
	get_tree().change_scene_to_file("res://Cenas/tutorial.tscn")
	
func _on_pressed_teste():
	OS.shell_open($CenterContainer/VBoxContainer/Teste.uri)
