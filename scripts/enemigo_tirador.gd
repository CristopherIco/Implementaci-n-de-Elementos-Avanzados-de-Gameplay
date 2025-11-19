extends "res://scripts/enemigo_base.gd"


# Referencias
@onready var shoot_timer = $ShootTimer
@onready var spawn_point = $pivot/Mage/Rig_Medium/Skeleton3D/BoneAttachment3D/SpawnPoint

# Cargar la bala (Preload)
var projectile_scene = preload("res://Scenas/Projectile.tscn")

func _ready():
	# Conectar señales de detección (heredadas)
	detection_range.body_entered.connect(_on_body_entered)
	detection_range.body_exited.connect(_on_body_exited)

func _physics_process(delta):
	super(delta) # Gravedad básica

	if target:
		# 1. MIRAR AL JUGADOR (Solo rotación Y)
		var target_pos = target.global_position
		var my_pos = global_position
		target_pos.y = my_pos.y # Ignoramos la altura para no inclinarnos
		look_at(target_pos, Vector3.UP)
		
		# 2. LÓGICA DE DISPARO
		if shoot_timer.is_stopped():
			disparar()
	else:
		# Si no hay objetivo, animación Idle
		anim_state.travel("Idle")
	
	move_and_slide()

func disparar():
	# Iniciar cooldown
	shoot_timer.start()
	
	# Animación de ataque
	anim_state.travel("Attack") # Asegúrate de tener esta animación en el Tree
	
	# --- CREAR LA BALA ---
	var bala = projectile_scene.instantiate()
	
	# Ponerla en el SpawnPoint
	bala.global_position = spawn_point.global_position
	
	# Calcular dirección hacia el jugador
	# Usamos el SpawnPoint para que la bala salga recta desde donde miramos
	var direccion_bala = (spawn_point.global_transform.basis.z).normalized()
	# Ojo: Si la bala sale hacia atrás, usa "-spawn_point..."
	
	bala.direction = direccion_bala
	
	# Añadir al mundo (NO como hijo del enemigo, sino del nivel)
	get_tree().root.add_child(bala)

# --- SEÑALES (Igual que en el perseguidor) ---
func _on_body_entered(body):
	if body.is_in_group("player"):
		target = body

func _on_body_exited(body):
	if body.is_in_group("player"):
		target = null
