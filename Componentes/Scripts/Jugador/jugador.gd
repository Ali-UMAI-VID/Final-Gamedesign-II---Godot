extends CharacterBody2D
class_name  Jugador

#var movimiento_lateral_activado : bool = true
@onready var point_light_2d = $PointLight2D
@onready var audio_poco_oxigeno:AudioStreamPlayer2D = $AudioPocoOxigeno

func _ready():
	audio_poco_oxigeno.play()

func _physics_process(delta):
	var oxigeno_normalizado = clamp(Globales.oxigeno / 100.0, 0.0, 1.0)

	if Globales.esta_corriendo:
		audio_poco_oxigeno.pitch_scale = 1.5
	else:
		audio_poco_oxigeno.pitch_scale = lerp(1.5, 1.0, oxigeno_normalizado)

	if Globales.nivel_terminado:
		audio_poco_oxigeno.stop()
