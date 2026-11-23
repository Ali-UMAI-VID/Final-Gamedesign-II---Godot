extends Area2D

@onready var tecla_e = $TeclaE
var jugador_dentro = false
@export var numero_mapa: int
func _on_body_entered(body):
	if body is Jugador:
		Globales.frame_pantalla = numero_mapa
		jugador_dentro = true
		
func _physics_process(_delta):
	
	#print(Globales.puede_moverse)
	if jugador_dentro and Globales.mostrando_mapa == false:
		tecla_e.modulate.a = 1.0

		if Input.is_action_just_pressed("Accion"):
			Globales.puede_moverse = false
			Globales.mostrando_mapa = true
			tecla_e.modulate.a = 0.0

	else:
		tecla_e.modulate.a = 0.0

func _on_body_exited(body):
	if body is Jugador:
		jugador_dentro = false
		tecla_e.modulate.a = 0.0
