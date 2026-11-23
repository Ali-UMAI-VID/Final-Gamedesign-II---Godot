extends CanvasLayer
@onready var barra_oxigeno = $BarraOxigeno
@onready var barra_vida = $BarraVida
@onready var misiones = $Misiones
@onready var mapa = $Mapa

var esperando_cierre = false

func _physics_process(_delta):
	mapa.frame = Globales.frame_pantalla
	misiones.text = "Mision: 
. " + str(Globales.tarjetas) + "/3 de tarjetas
.	Activar la autodestrucción"

	if Globales.mostrando_mapa == true:
		mapa.modulate.a = 1.0
		Globales.puede_moverse = false

		if esperando_cierre == false:
			esperando_cierre = true	
			await get_tree().create_timer(0.5).timeout

		if esperando_cierre == true and Input.is_action_just_pressed("Accion"):
			Globales.mostrando_mapa = false
			Globales.puede_moverse = true
			print("true por cerrar el mapa")
			esperando_cierre = false

	else:
		mapa.modulate.a = 0.0
		esperando_cierre = false
