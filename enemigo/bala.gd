extends Area2D

var velocidad: float = 400.0
var direccion: Vector2 = Vector2.ZERO

func _physics_process(delta: float) -> void:
	# Movemos la bala
	position += direccion * velocidad * delta
	
	# Hacemos que la imagen gire para apuntar hacia donde viaja
	rotation = direccion.angle()

# Conectá la señal 'body_entered' del Area2D a esta función
func _on_body_entered(body: Node2D) -> void:
	# Si choca contra tu jugador (o lo que sea que reciba daño), le pega y se borra
	if body.has_method("recibir_dano"):
		body.recibir_dano(1)
	#queue_free()

# Conectá la señal 'screen_exited' del VisibleOnScreenNotifier2D a esta función
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	# Esto es OBLIGATORIO en un bullet hell: borra la bala si sale de la pantalla
	queue_free()
