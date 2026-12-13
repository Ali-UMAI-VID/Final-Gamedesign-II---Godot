extends Node2D
class_name nivel
@export_file_path("*.tscn") var escena_menu_path : String
@onready var master_volumen = AudioServer.get_bus_index("Master")
@onready var música_volumen = AudioServer.get_bus_index("Musica")
@onready var efectos_volumen = AudioServer.get_bus_index("Efectos")
@export_file_path("*.tscn") var escena_final_path : String
var victoria_activada: bool = false

@export var enemigo: EnemigoIA

@onready var jugador = $Jugador
var timer_oxigeno: float = 3

@onready var oxigeno = $Jugador/Interfaz/Oxigeno


@onready var luz_animacion = $LuzAnimacion

#puerta

var area_salida = false

@onready var punto_enemigo_1 = $Punto_enemigo1
@onready var punto_enemigo_2 = $Punto_enemigo2
@onready var punto_enemigo_3 = $Punto_enemigo3
@onready var punto_enemigo_4 = $Punto_enemigo4
@onready var punto_enemigo_5 = $Punto_enemigo5
@onready var punto_enemigo_6 = $Punto_enemigo6
@onready var punto_enemigo_7 = $Punto_enemigo7
@onready var audio_enemigo_final = $AudioEnemigoFinal

@onready var audio_motor = $AreaRuidoMotor/AudioMotor


@onready var pausa = $Pausa
@onready var alarma_final = $AlarmaFinal

@onready var volver_al_menú = $"Pausa/Volver al menú"
var no_luz: bool = false

func _ready():
	pausa.visible = false
	#Globales.tarjetas = 3

func _process(delta):
	
	if Globales.vidas == 1 and Globales.nivel_terminado == false:
		alarma_final.stop()
		luz_animacion.play("Luz")

	elif Globales.timer <= 59 and not no_luz:
		if not alarma_final.playing:
			alarma_final.play()
			luz_animacion.play("Timer")

	else:
		alarma_final.stop()
		luz_animacion.stop()
		
		
	if area_salida == true:
		pass
		#if Input.is_action_pressed("Accion"):
			#print("pasa")
			#animacion_puerta_3.play("Puerta")
			#await animacion_puerta_3.animation_finished
			#jugador.position = Vector2(1291.0, 404)

	$Jugador/Interfaz.barra_oxigeno.value = Globales.oxigeno
	$Jugador/Interfaz.barra_vida.value = Globales.vidas * 33.33

func _physics_process(delta):

	get_tree().paused = pausa.visible

	if Globales.mostrando_mapa == true:
		oxigeno.modulate.a = 0.0
	else: oxigeno.modulate.a = 1.0
	var punto_actual: Area2D = null

	if is_instance_valid(enemigo):
		match Globales.ene_sigue_a:
			1:
				punto_actual = punto_enemigo_1
			2:
				punto_actual = punto_enemigo_2
			3:
				punto_actual = punto_enemigo_3
			4:
				punto_actual = punto_enemigo_4
			5:
				punto_actual = punto_enemigo_5
			6:
				punto_actual = punto_enemigo_6
			7:
				punto_actual = punto_enemigo_7

		if is_instance_valid(punto_actual):
			if enemigo.global_position.distance_to(punto_actual.global_position) < 10:
				Globales.ene_sigue_a += 1

		if Globales.ene_sigue_a > 7:
			Globales.ene_sigue_a = 1
	
	
	if Globales.vidas <= 0 or Globales.timer == 0:
		get_tree().change_scene_to_file("res://Componentes/Escenas/Niveles/perdiste.tscn")
	if Globales.oxigeno <= 0:
		get_tree().change_scene_to_file("res://Componentes/Escenas/Niveles/perdiste.tscn")
	
	oxigeno.text = str(int(Globales.oxigeno)) + "%"
 #1 es izquierda, 2 es derecha, 3 arriba y 4 abajo
	#if puerta != 0:
	#	Globales.puede_moverse = false







	#if puerta == 3:  #arriba
		#if Input.is_action_just_pressed("Accion") and Globales.puede_moverse == true:
			#print(jugador.position.y)
			#Globales.puede_moverse = false
			#animacion_puerta.play("Puerta")
			#await animacion_puerta.animation_finished
			#jugador.position.y -= 50
			#puerta = 0
			#print(jugador.position.y)
			#Globales.puede_moverse = true



func _on_area_puerta_salida_body_entered(body):
	if body is Jugador:
		if Globales.tarjetas == 3:
			area_salida = true

func _on_area_puerta_salida_area_exited(area):
	if area is Jugador:
		if Globales.tarjetas == 3:
			area_salida = false


#func _on_area_ruido_motor_body_entered(body):
	#if body is Jugador:
		#audio_motor.play()


func _on_area_muerte_salida_body_entered(body):
	if body is EnemigoIA:
		Globales.vidas = 0

func _on_area_fin_juego_body_entered(body):
	if body is Jugador and not victoria_activada:
		Globales.nivel_terminado = true
		no_luz = true
		Globales.oxigeno = 100
		victoria_activada = true

		Globales.puede_moverse = false
		luz_animacion.stop()
		luz_animacion.play("RESET")

		if is_instance_valid(enemigo):
			audio_enemigo_final.play()
			enemigo.queue_free()

		await get_tree().create_timer(5.0).timeout

		get_tree().change_scene_to_file("res://Componentes/Escenas/Niveles/victoria.tscn")

func _on_volver_al_menú_pressed():
	pausa.visible = false
	get_tree().paused = false
	Globales.oxigeno = 100
	Globales.vidas = 3
	Globales.tarjetas = 0
	get_tree().change_scene_to_file("res://Componentes/Escenas/Niveles/menu.tscn")
