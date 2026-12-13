extends Node

var puede_moverse: bool = true	#para que no se mueva dentro de las puertas

var esta_corriendo : bool = false
var oxigeno: float = 100
var gana_oxigeno : bool = false
var mostrando_mapa: bool = false
var toca_pantalla: bool = false
var frame_pantalla: int = 0
var vidas: int = 3
var timer: float = 60
#var direccion_enemigo: Vector2 = Vector2.UP
#var direccion_jugador: Vector2 = Vector2.UP
var ene_sigue_a: int = 0
var ene_persigue: bool = false
var tarjetas: int  = 0

var nivel_terminado: bool = false
