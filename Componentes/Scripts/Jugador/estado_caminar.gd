extends Estado
class_name EstadoCaminar
@onready var animacion_jugador = $"../../AnimacionJugador"
@onready var jugador = $"../.."
@export var velocidad : float = 100
@onready var luz_jugador = $"../../LuzJugador"
@onready var audio_pasos : AudioStreamPlayer2D = $"../../AudioPasos"


func entrada():
	pass
	#maquina.jugador.movimiento_lateral_activado = true
func _physics_process(delta):
	var direccion := Vector2.ZERO

	# Comprobar si está corriendo
	Globales.esta_corriendo = (
		Input.is_action_pressed("Correr")
		and Globales.puede_moverse
	)

	# Establecer velocidad
	if not Globales.puede_moverse:
		velocidad = 0
		audio_pasos.stop()
	elif Globales.esta_corriendo:
		velocidad = 200
		audio_pasos.pitch_scale = 1.3
		
	else:
		audio_pasos.pitch_scale = 1.0
		velocidad = 100

	if Globales.puede_moverse == true and Globales.nivel_terminado == false:
		# Movimiento horizontal
		if Input.is_action_pressed("Mov_izquierda"):
			direccion.x = -1
			animacion_jugador.flip_h = true

		elif Input.is_action_pressed("Mov_derecha"):
			direccion.x = 1
			animacion_jugador.flip_h = false

		# Movimiento vertical
		if Input.is_action_pressed("Mov_arriba"):
			direccion.y = -1

		elif Input.is_action_pressed("Mov_abajo"):
			direccion.y = 1
		
		if Input.is_action_just_pressed("Accion"):
			audio_pasos.stop()

		# Elegir una sola animación
		if direccion.y < 0:
			animacion_jugador.play("Caminar_espalda")
		elif direccion.y > 0:
			animacion_jugador.play("Caminar_frente")
		elif direccion.x != 0:
			animacion_jugador.play("Caminar_der_izq")
		else:
			jugador.velocity = Vector2.ZERO
			animacion_jugador.stop()
			audio_pasos.stop()

		# Sonido de pasos
		if direccion != Vector2.ZERO:
			if not audio_pasos.playing:
				audio_pasos.play()
		else:
			audio_pasos.stop()

		direccion = direccion.normalized()
		jugador.velocity = direccion * velocidad
		jugador.move_and_slide()

		# Elegir una sola animación
		if direccion.y < 0:
			animacion_jugador.play("Caminar_espalda")
		elif direccion.y > 0:
			animacion_jugador.play("Caminar_frente")
		elif direccion.x != 0:
			animacion_jugador.play("Caminar_der_izq")
		else:
			animacion_jugador.stop()

		direccion = direccion.normalized()
		jugador.velocity = direccion * velocidad
		jugador.move_and_slide()

	else:
		jugador.velocity = Vector2.ZERO
		animacion_jugador.stop()

func _on_area_jugador_area_entered(area):
	if area.is_in_group("Carga_oxigeno"):
		maquina.transcicionar("Estado_Oxigeno")
	if area.is_in_group("Final"):
		luz_jugador.visible = false
