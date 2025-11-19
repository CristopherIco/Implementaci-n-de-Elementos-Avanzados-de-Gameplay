extends CharacterBody3D

# --- VARIABLES COMUNES ---
@export var speed = 3.0
@export var health = 50
@export var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

# --- REFERENCIAS A NODOS COMUNES ---
# (Asegúrate de que los nombres coincidan con tu escena EnemigoBase)
@onready var detection_range = $DetectionRange
@onready var nav_agent = $NavigationAgent3D
@onready var anim_tree = $AnimationTree
@onready var anim_state = $AnimationTree["parameters/playback"]
@onready var pivot = $pivot

var target = null # El jugador (cuando sea detectado)

# La física base (solo gravedad)
# Los enemigos "hijos" añadirán su propia lógica aquí
func _physics_process(delta):
	# Aplicar gravedad si no está en el suelo
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	# Por defecto, el enemigo no se mueve
	velocity.x = 0
	velocity.z = 0

# --- FUNCIONES COMUNES ---
# Todos los enemigos pueden tomar daño
func tomar_daño(cantidad):
	health -= cantidad
	print("¡Enemigo golpeado! Salud: ", health)
	if health <= 0:
		morir()

# Todos los enemigos pueden morir
func morir():
	print("Enemigo ha muerto")
	# Aquí iría la animación de muerte
	# anim_state.travel("Muerte")
	queue_free() # Por ahora, solo desaparece
