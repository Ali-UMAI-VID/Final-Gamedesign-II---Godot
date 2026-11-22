extends Node2D

@onready var tecla_e = $TeclaE
var dentro = false
@onready var texto_timer = $TextoTimer

@onready var area_tecla = $AreaTecla

func _on_area_tecla_body_entered(body):
	dentro = true
	if body is Jugador:
		tecla_e.modulate.a = 1.0
func _physics_process(delta):
	texto_timer.text = str(int(Globales.timer))

	if dentro == true:
		if Input.is_action_just_pressed("Accion"):
			area_tecla.queue_free()
			tecla_e.queue_free()
			texto_timer.modulate.a = 1.0
			dentro = false

	if texto_timer.modulate.a == 1.0:
		Globales.timer -= 1* delta
