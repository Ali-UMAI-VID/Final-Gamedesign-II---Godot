extends Area2D

@onready var tecla_e = $TeclaE
var jugador_dentro = false
@export var numero_mapa: int
@onready var audio_mapa = $AudioMapa


func _on_body_entered(body):
	if body is Jugador:
		Globales.frame_pantalla = numero_mapa
		jugador_dentro = true
		
func _process(_delta):
	if jugador_dentro and not Globales.mostrando_mapa:
		tecla_e.modulate.a = 1.0
	else:
		tecla_e.modulate.a = 0.0
		
func _input(event):
	if jugador_dentro and not Globales.mostrando_mapa:
		if event.is_action_pressed("Accion") and not event.is_echo():
			audio_mapa.play()
			Globales.puede_moverse = false
			Globales.mostrando_mapa = true
			tecla_e.modulate.a = 0.0
			get_viewport().set_input_as_handled()
			
func _on_body_exited(body):
	if body is Jugador:
		jugador_dentro = false
		tecla_e.modulate.a = 0.0
