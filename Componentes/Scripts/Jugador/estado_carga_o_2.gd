extends Estado
class_name EstadoOxigeno
var carga_oxigeno : bool = false
func entrada():
	carga_oxigeno = true
	
func _process(delta):
	if carga_oxigeno == true:
		if Input.is_action_pressed("Accion"):
			Globales.puede_moverse = false
		else:
			Globales.puede_moverse = true
			#print ("true porque no apreta E")


func _on_area_jugador_area_exited(area):
	if area.is_in_group("Carga_oxigeno"):
		carga_oxigeno = false
		maquina.transcicionar("Estado_Caminar")
		return
