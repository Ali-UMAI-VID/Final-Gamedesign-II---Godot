extends Estado
class_name EstadoCaminar
@onready var animacion_jugador = $"../../AnimacionJugador"
@onready var jugador = $"../.."
@export var velocidad : float = 100
@onready var corriendo : AudioStreamPlayer2D = $"../../Corriendo"
@onready var poco_oxigeno : AudioStreamPlayer2D = $"../../Poco_Oxigeno"
@onready var luz_jugador = $"../../LuzJugador"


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
	elif Globales.esta_corriendo:
		velocidad = 200
	else:
		velocidad = 100

	if Globales.puede_moverse:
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
