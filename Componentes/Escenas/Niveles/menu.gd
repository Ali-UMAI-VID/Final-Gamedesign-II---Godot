extends Control

@onready var audio_menu = $AudioMenu

func _ready():
	audio_menu.play()

func _on_jugar_boton_pressed():
	get_tree().change_scene_to_file("res://Componentes/Escenas/Niveles/nivel.tscn")
