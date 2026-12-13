extends Node2D

@onready var tecla_e = $TeclaE
var dentro = false
@onready var texto_timer = $TextoTimer
@onready var area_tecla = $AreaTecla
@onready var animacion_peligro = $AnimacionPeligro
@onready var audio_boton = $AudioBoton

func _on_area_tecla_body_entered(body):
	if body is Jugador:
		dentro = true
func _physics_process(delta):
	texto_timer.text = str(int(Globales.timer))
	if dentro == true:
		tecla_e.modulate.a = 1.0
		if Input.is_action_just_pressed("Accion"):
			audio_boton.play()
			area_tecla.queue_free()
			tecla_e.queue_free()
			animacion_peligro.play("Animacion_peligro")
			await animacion_peligro.animation_finished
			texto_timer.modulate.a = 1.0
			dentro = false

	if texto_timer.modulate.a == 1.0:
		Globales.timer -= 1* delta

func _on_area_tecla_body_exited(body):
	dentro = false
	if dentro == false:
		tecla_e.modulate.a = 0
