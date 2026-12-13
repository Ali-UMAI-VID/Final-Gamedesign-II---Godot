extends Node2D
class_name puerta

@onready var animacion_puerta = $AnimacionPuerta
@onready var colision_puerta = $StaticBody2D/ColisionPuerta
@export var puerta_nivel: int = 0
@onready var luz_superior = $LuzSuperior
@onready var luz_inferior = $LuzInferior
@onready var sonido_puerta_entrada = $SonidoPuertaEntrada
@onready var sonido_puerta_salida = $SonidoPuertaSalida


var jugador_dentro: bool = false
var enemigo_dentro: bool = false

var dentro: bool = false

func _physics_process(_delta):
	if Globales.nivel_terminado == true:
		luz_inferior.visible = false
		luz_superior.visible = false

	if jugador_dentro or enemigo_dentro:
		animacion_puerta.frame = 1
		colision_puerta.disabled = true
	else:
		animacion_puerta.frame = 0
		colision_puerta.disabled = false

func _on_area_puerta_body_entered(body):
	if body is Jugador:
		if puerta_nivel == 0 or (puerta_nivel == 1 and Globales.tarjetas == 3):
			jugador_dentro = true
			sonido_puerta_entrada.play()
		if puerta_nivel == 2 and Globales.timer < 60:
			jugador_dentro = true
			sonido_puerta_entrada.play()
	if body is EnemigoIA:
		if puerta_nivel == 0 or (puerta_nivel == 1 and Globales.tarjetas == 3):
			enemigo_dentro = true
			sonido_puerta_entrada.play()
		if puerta_nivel == 2 and Globales.timer < 60:
			enemigo_dentro = false
func _on_area_puerta_body_exited(body):
	if body is Jugador:
		if puerta_nivel == 0 or (puerta_nivel == 1 and Globales.tarjetas == 3):
			sonido_puerta_salida.play()
			jugador_dentro = false
			
		if puerta_nivel == 2 and Globales.timer < 60:
			sonido_puerta_salida.play()
			jugador_dentro = false

	if body is EnemigoIA:
		if puerta_nivel == 0 or (puerta_nivel == 1 and Globales.tarjetas == 3):
			sonido_puerta_salida.play()
			enemigo_dentro = false
