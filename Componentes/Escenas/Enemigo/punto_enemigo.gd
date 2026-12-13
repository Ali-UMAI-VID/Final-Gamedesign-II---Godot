extends Area2D
@export var nro_punto: int = 0

func _physics_process(delta):
	pass
	#if Globales.ene_sigue_a == nro_punto:
		#print(Globales.ene_sigue_a)


func _on_area_entered(area):
	if area.is_in_group("Punto_enemigo"):
		#print("Detector activado: ", nro_punto)
		Globales.ene_sigue_a = nro_punto
		#print("Nuevo punto: ", Globales.ene_sigue_a)
