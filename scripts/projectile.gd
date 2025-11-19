extends Area3D

var speed = 15.0
var damage = 10
var direction = Vector3.FORWARD

func _ready():
	# Conectar señales
	body_entered.connect(_on_body_entered)
	$LifeTime.timeout.connect(queue_free) # Se borra al acabar el tiempo

func _physics_process(delta):
	# Moverse en la dirección asignada
	global_position += direction * speed * delta

func _on_body_entered(body):
	# Si choca con el jugador
	if body.is_in_group("player"):
		if body.has_method("tomar_daño"):
			body.tomar_daño(damage)
		queue_free() # Se destruye al impactar
	
	# Si choca con el escenario (paredes, suelo)
	#elif not body.is_in_group("enemy"): 
		#queue_free()
