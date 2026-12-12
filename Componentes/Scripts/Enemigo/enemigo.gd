extends CharacterBody2D
class_name EnemigoIA

@onready var navigation_agent_2d = $NavigationAgent2D
@export var mirada : Area2D
@export var waypoints: Array[Marker2D]
@export var speed: float
@export var Cercania_sonido : AudioStreamPlayer2D

var veloPerseguir: int = 50
@export var player: Jugador

@onready var timer_perseguir = $TimerPerseguir

var current_index : int = 0 # numero de waypoint que esta el jugador
var is_waiting : bool = false #espera entre waypoints
#var direccion : Vector2 = Vector2.ZERO
var estado : String = "vigilando"

@onready var punto_enemigo_2 = $"../Punto_enemigo2"
@onready var punto_enemigo_1 = $"../Punto_enemigo1"
@onready var punto_enemigo_3 = $"../Punto_enemigo3"
@onready var punto_enemigo_4 = $"../Punto_enemigo4"
@onready var punto_enemigo_5 = $"../Punto_enemigo5"
@onready var punto_enemigo_6 = $"../Punto_enemigo6"
@onready var punto_enemigo_7 = $"../Punto_enemigo7"
@onready var sprite_enemigo = $SpriteEnemigo
@onready var timer_ataque = $TimerAtaque


var direction:Vector2
var jugador_en_mirada: bool = false
var ultimo_punto: int = 0
var persecucion_activa: bool = false
var colision_jugador:bool = false
func _ready():

	Globales.ene_sigue_a = 1

func _physics_process(_delta):

	if direction.x < 0:
		sprite_enemigo.flip_h = false # Mira a la izquierda
	elif direction.x > 0:
		sprite_enemigo.flip_h = true # Mira a la derecha

	if Globales.timer <= 59:
		estado = "persiguiendo"

	match estado:
		"vigilando":
			_ene_vigilando()
		"persiguiendo":
			_ene_persiguiendo()
		"muerto":
			_ene_muerto()

	move_and_slide()


# -------------------------
# VIGILANDO
# -------------------------

func _ene_vigilando():
	sprite_enemigo.play("Normal")
	print("Punto actual: ", ultimo_punto)
	print("Punto global: ", Globales.ene_sigue_a)
	print("Destino: ", navigation_agent_2d.target_position)
	veloPerseguir = 70

	if Globales.ene_sigue_a != ultimo_punto:
		ultimo_punto = Globales.ene_sigue_a

		match ultimo_punto:
			1:
				navigation_agent_2d.target_position = punto_enemigo_1.global_position
			2:
				navigation_agent_2d.target_position = punto_enemigo_2.global_position
			3:
				navigation_agent_2d.target_position = punto_enemigo_3.global_position
			4:
				navigation_agent_2d.target_position = punto_enemigo_4.global_position
			5:
				navigation_agent_2d.target_position = punto_enemigo_5.global_position
			6:
				navigation_agent_2d.target_position = punto_enemigo_6.global_position
			7:
				navigation_agent_2d.target_position = punto_enemigo_7.global_position

	direction = global_position.direction_to(
		navigation_agent_2d.get_next_path_position()
	)

	velocity = direction * veloPerseguir


# -------------------------
# PERSIGUIENDO
# -------------------------

func _ene_persiguiendo():
	sprite_enemigo.play("Persecusión")
	if Globales.timer <= 59:
		veloPerseguir = 70
	if Globales.timer == 60:
		veloPerseguir = 110

	navigation_agent_2d.target_position = player.global_position

	direction = global_position.direction_to(
		navigation_agent_2d.get_next_path_position()
	)

	velocity = direction * veloPerseguir


# -------------------------
# MUERTO
# -------------------------

func _ene_muerto():
	pass


# -------------------------
# PERSECUCION
# -------------------------

func _iniciar_persecucion():

	if persecucion_activa:
		return

	persecucion_activa = true

	while jugador_en_mirada:
		estado = "persiguiendo"
		await get_tree().create_timer(5.0).timeout

	estado = "vigilando"
	ultimo_punto = 0
	persecucion_activa = false


func _on_mirada_enemigo_body_entered(body):
	if body is Jugador:
		jugador_en_mirada = true
		estado = "persiguiendo"
		_iniciar_persecucion()


func _on_mirada_enemigo_body_exited(body):
	if body is Jugador:
		jugador_en_mirada = false


# -------------------------
# SONIDO
# -------------------------

func _on_area_ruido_ene_body_entered(body):
	if body is Jugador:
		Cercania_sonido.play()


func _on_area_ruido_ene_body_exited(body):
	if body is Jugador:
		Cercania_sonido.stop()


# -------------------------
# ATAQUE
# -------------------------

func _on_ataque_area_body_entered(body):
	if body is Jugador:
		colision_jugador = true

		sprite_enemigo.play("Ataque")

		# Resta la primera vida inmediatamente
		Globales.vidas -= 1

		# Inicia el contador
		timer_ataque.start()


func _on_ataque_area_body_exited(body):
	if body is Jugador:
		colision_jugador = false
		timer_ataque.stop()


func _on_timer_ataque_timeout():
	if colision_jugador == true:
		Globales.vidas -= 1
		timer_ataque.start()
