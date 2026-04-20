extends CharacterBody2D

# Cargamos la escena de tu bala de prueba
const BALA = preload("res://bala.tscn")

@onready var canon = $Canon
@onready var timer_disparo = $TimerDisparo

# Variables para controlar el patrón
var velocidad_giro: float = 5.0 # Qué tan rápido gira la espiral
var vida_boss: int = 100
var fase_actual: int = 1

func _process(delta: float) -> void:
	# Hacemos que el cañón esté girando constantemente
	canon.rotation += velocidad_giro * delta

# Esta función se ejecuta cada vez que el Timer llega a 0 (ej: cada 0.1 seg)
func _on_timer_disparo_timeout() -> void:
	if fase_actual == 1:
		disparar_espiral()

func disparar_espiral() -> void:
	var nueva_bala = BALA.instantiate()
	
	nueva_bala.global_position = canon.global_position
	
	# La magia: le decimos a la bala que su dirección es hacia donde esté apuntando el cañón giratorio
	# Vector2.RIGHT.rotated(angulo) crea un vector apuntando hacia ese ángulo
	nueva_bala.direccion = Vector2.RIGHT.rotated(canon.rotation)
	
	get_tree().root.add_child(nueva_bala)
