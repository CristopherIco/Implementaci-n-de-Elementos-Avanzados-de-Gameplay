extends "res://scripts/enemigo_persecucion.gd"
# Distancia a la que aparece para asustarte (muy cerca)
@export var distancia_susto = 4.0 

var esta_revelado = false

func _ready():
	super() # Conectar señales del padre
	
	# 1. Volverse invisible al inicio
	# Ocultamos el Pivot donde está el modelo
	pivot.visible = false 
	
	# (Opcional) Desactivar la barra de vida si tienes una UI flotante
	
func _physics_process(delta):
	# Si YA fue revelado, se comporta como un perseguidor normal
	if esta_revelado:
		super(delta) # Ejecuta el código de perseguir/atacar del padre
		return

	# --- LÓGICA DE SIGILO ---
	# Mientras está oculto, no se mueve. Solo vigila.
	
	if target:
		var distancia = global_position.distance_to(target.global_position)
		
		if distancia < distancia_susto:
			revelar()

func revelar():
	print("¡SORPRESA!")
	esta_revelado = true
	
	# 1. Hacerse visible
	pivot.visible = true
	
	$CollisionShape3D.set_deferred("disabled", false)
