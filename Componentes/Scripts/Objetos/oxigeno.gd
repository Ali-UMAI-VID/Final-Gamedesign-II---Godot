extends Area2D

var jugador_dentro: bool = false
@onready var tecla_e = $TeclaE
@onready var luz_oxigeno = $LuzOxigeno
@onready var cargando_oxigeno: AudioStreamPlayer2D = $CargandoOxigeno

func _physics_process(delta):
	if Globales.nivel_terminado == true:
		luz_oxigeno.visible = false
	
	
	if Globales.gana_oxigeno == false:
		if Globales.esta_corriendo == false:
			Globales.oxigeno -= 0.4 * delta
		else: Globales.oxigeno -= 3.5 * delta
	if Globales.gana_oxigeno == true:
		Globales.oxigeno += delta * 7

	if Globales.oxigeno >= 100:
		Globales.oxigeno = 100

func _process(delta):
	if jugador_dentro:
		if Input.is_action_pressed("Accion"):
			Globales.gana_oxigeno = true
			if not cargando_oxigeno.playing:
				cargando_oxigeno.play()
		else:
			Globales.gana_oxigeno = false
			cargando_oxigeno.stop()

func _on_body_entered(body):
	if body is Jugador:
		jugador_dentro = true

func _on_body_exited(body):
	if body is Jugador:
		jugador_dentro = false


func _on_area_tecla_body_entered(body):
	if body is Jugador:
		tecla_e.modulate.a = 1.0


func _on_area_tecla_body_exited(body):
	if body is Jugador:
		tecla_e.modulate.a = 0.0
