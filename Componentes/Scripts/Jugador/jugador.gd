extends CharacterBody2D
class_name  Jugador

#var movimiento_lateral_activado : bool = true
@onready var point_light_2d = $PointLight2D
@onready var poco_oxigeno:AudioStreamPlayer2D = $Poco_Oxigeno
@onready var corriendo = $Corriendo

func _ready():
	poco_oxigeno.play()

func _physics_process(delta):
	var oxigeno_normalizado = clamp(Globales.oxigeno / 100.0, 0.0, 1.0)

	# Tono del sonido de oxígeno
	poco_oxigeno.pitch_scale = lerp(1.5, 1.0, oxigeno_normalizado)

	# Tono del sonido al correr
	corriendo.pitch_scale = lerp(1.15, 0.86, oxigeno_normalizado)

	# Controlar sonidos
	if Globales.esta_corriendo:
		_sonido_correr()
	else:
		_sonido_oxigeno()


func _sonido_correr():

	if not corriendo.playing:
		poco_oxigeno.stop()
		corriendo.play()


func _sonido_oxigeno():

	if not poco_oxigeno.playing:
		corriendo.stop()
		poco_oxigeno.play()
