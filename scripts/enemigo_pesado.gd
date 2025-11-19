extends "res://scripts/enemigo_persecucion.gd"


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
@export var fuerza_empuje = 25.0
func _efecto_ataque_extra(body):
	if body.has_method("recibir_empuje"):
		# Calculamos la dirección: Desde el tanque hacia el jugador
		var direccion = (body.global_position - global_position).normalized()
		direccion.y = 0.5 # Empujamos un poco hacia arriba también
		
		body.recibir_empuje(direccion * fuerza_empuje)
		print("¡Jugador empujado!")
func _physics_process(delta: float) -> void:
	super(delta)
	pass
	
