extends Control
@export_file_path("*.tscn") var escena_menu_path : String

var posicion_final: Vector2 = Vector2(691.0, -340)
@onready var nave_sprite = $NaveSprite
@onready var explosion_sprite = $ExplosionSprite
@onready var timer_explosion = $TimerExplosion

func _ready():
	explosion_sprite.visible = true
	explosion_sprite.play("default")

	# Movimiento de la nave
	var tween = create_tween()
	tween.tween_property(
		nave_sprite,
		"position",
		posicion_final,
		3.0
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	# Esperar a que termine el recorrido
	await tween.finished

	# Detener y ocultar la explosión
	explosion_sprite.stop()
	explosion_sprite.visible = false

func _on_menu_boton_pressed():
	get_tree().change_scene_to_file("res://Componentes/Escenas/Niveles/menu.tscn")

func _on_salir_boton_pressed():
	get_tree().quit()
