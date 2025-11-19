extends Area3D

@export var daño = 30

func _ready():
	# Conectamos las señales aquí mismo para no liarnos
	body_entered.connect(_on_body_entered)
	$Timer.timeout.connect(_explotar)

# 1. Detectar al jugador
func _on_body_entered(body):
	if body.is_in_group("player"):
		print("¡BIP! ¡BIP! ¡Mina activada!")
		# Cambiamos el color o hacemos algo visual (Opcional)
		# Iniciamos la cuenta regresiva
		$Timer.start()

# 2. ¡BOOM!
func _explotar():
	print("¡BOOOOM!")
	
	# Buscamos quiénes están dentro del área en este momento exacto
	var cuerpos = get_overlapping_bodies()
	
	for cuerpo in cuerpos:
		if cuerpo.is_in_group("player") and cuerpo.has_method("tomar_daño"):
			cuerpo.tomar_daño(daño)
			
			# Si tienes el sistema de empuje, ¡empújalo!
			if cuerpo.has_method("recibir_empuje"):
				var direccion = (cuerpo.global_position - global_position).normalized()
				cuerpo.recibir_empuje(direccion * 20.0)

	# Efecto visual (Desaparecer)
	queue_free()
	
