extends CanvasLayer
@onready var master_volumen = AudioServer.get_bus_index("Master")
@onready var música_volumen = AudioServer.get_bus_index("Musica")
@onready var efectos_volumen = AudioServer.get_bus_index("Efectos")

@onready var sonido = $VBoxContainer/TabContainer/Sonido

var mostrar_pausa: bool = false
@onready var pausa = $"."


func _ready():
	sonido.visible = true

func _physics_process(delta):
	if Input.is_action_just_pressed("Pausa"):
		mostrar_pausa = not mostrar_pausa
		pausa.visible = mostrar_pausa

	get_tree().paused = mostrar_pausa

func _on_slider_general_value_changed(value):
	AudioServer.set_bus_volume_db(master_volumen, value)
	AudioServer.set_bus_mute(master_volumen, value <= -50)


func _on_slider_música_value_changed(value):
	AudioServer.set_bus_volume_db(música_volumen, value)
	AudioServer.set_bus_mute(música_volumen, value <= -50)


func _on_slider_efectos_value_changed(value):
	AudioServer.set_bus_volume_db(efectos_volumen, value)
	AudioServer.set_bus_mute(efectos_volumen, value <= -50)
