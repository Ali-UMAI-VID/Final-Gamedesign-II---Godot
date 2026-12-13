extends CanvasLayer
@onready var barra_oxigeno = $BarraOxigeno
@onready var barra_vida = $BarraVida
@onready var mapa = $Mapa
@onready var tarjetas = $Tarjetas
@onready var autodestruccion = $Autodestruccion
@onready var salir = $Salir
@onready var animacion_misiones = $AnimacionMisiones
@onready var interfaz = $"."
@onready var audio_mapa = $AudioMapa

var esperando_cierre: bool = false


func _physics_process(_delta):
	if Globales.nivel_terminado == true:
		interfaz.visible = false
	
	mapa.frame = Globales.frame_pantalla
	if Globales.tarjetas < 3 and Globales.timer == 60:
		tarjetas.text = ". Recolectar " + str(Globales.tarjetas) + "/3 tarjetas para
		ingresar a la sala del reactor."

	if Globales.tarjetas == 3 and Globales.timer == 60:
		animacion_misiones.play("Tarjetas_animacion")
		await animacion_misiones.animation_finished
		tarjetas.visible = false
		autodestruccion.visible = true

	if Globales.timer <= 59:
		animacion_misiones.play("autodestruccion_animacion")
		await animacion_misiones.animation_finished
		autodestruccion.visible = false
		salir.visible = true


	if Globales.mostrando_mapa:
		mapa.modulate.a = 1.0
		Globales.puede_moverse = false
	else:
		mapa.modulate.a = 0.0
	
func _input(event):
	if Globales.mostrando_mapa:
		if event.is_action_pressed("Accion") and not event.is_echo():
			audio_mapa.play()
			Globales.mostrando_mapa = false
			Globales.puede_moverse = true
			mapa.modulate.a = 0.0
			get_viewport().set_input_as_handled()
