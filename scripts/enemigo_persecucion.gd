extends "res://scripts/enemigo_base.gd"
@export var stopping_distance = 1.5
@onready var attack_timer = $AttackTimer
# Esta función SÍ se ejecuta en _ready()
func _ready():
	# Conectamos las señales del 'DetectionRange' (que heredamos)
	detection_range.body_entered.connect(_on_body_entered)
	detection_range.body_exited.connect(_on_body_exited)

# ¡TODA la lógica de IA y movimiento va aquí!
func _physics_process(delta):
	if target:
		var distance = global_position.distance_to(target.global_position)

		if distance > stopping_distance:
			# --- LÓGICA DE PERSECUCIÓN ---
			# (Tu código de nav_agent, velocidad y rotación va aquí)
			nav_agent.set_target_position(target.global_position)
			# ... etc ...
			
			anim_state.travel("Run") 
		
		else:
			# --- LÓGICA DE ATAQUE (NUEVO) ---
			velocity.x = 0
			velocity.z = 0
			
			# Comprueba si el cooldown (timer) ha terminado
			if attack_timer.is_stopped():
				# ¡Ataca!
				
				# 1. Rota para mirar al jugador
				var dir = (target.global_position - global_position).normalized()
				dir.y = 0 # Aplanar la dirección
				pivot.look_at(global_position + dir, Vector3.UP)
				
				# 2. Inicia el cooldown
				attack_timer.start()
				
				# 3. Reproduce la animación de ataque
				anim_state.travel("Attack")
				
				# 4. ¡Inflige el daño!
				if target.has_method("tomar_daño"):
					target.tomar_daño(10)
					_efecto_ataque_extra(target) 
			else:
				# Si el timer está corriendo (en cooldown),
				# solo quédate en Idle (esperando)
				anim_state.travel("Idle")
	else:
		# --- LÓGICA OCIOSA ---
		velocity.x = 0
		velocity.z = 0
		anim_state.travel("Idle")
	
	move_and_slide()

func _efecto_ataque_extra(body):
	pass # Por defecto no hace nada


func _on_body_entered(body):
	if body.is_in_group("player"):
		print("¡Jugador detectado!")
		target = body

func _on_body_exited(body):
	if body.is_in_group("player"):
		print("Jugador perdido.")
		target = null
