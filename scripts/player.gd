extends CharacterBody3D


const SPEED = 3.0
const JUMP_VELOCITY = 6

# Referencia al nuevo nodo que rota
@onready var pivot = $Pivot
# Velocidad de la rotación
@export var rotation_speed = 10.0
@onready var camera = $Camera3D
@onready var animation_tree = $AnimationTree
@onready var state_machine = $AnimationTree["parameters/playback"]
@export var speed = 5.0
var coin_count =0 
signal salud_cambiada(nueva_salud)
signal coins_update (new_count)
var knockback = Vector3.ZERO
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
func _ready():
	
	add_to_group("player")
	salud_cambiada.connect($"../CanvasLayer/UI"._on_salud_cambiada)
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction :Vector3= (camera.global_transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		
		
		var rotation_direction = Vector3(direction.x, 0, direction.z)

		
		if rotation_direction.length() > 0.001: 
			
			pivot.basis = pivot.basis.slerp(Basis.looking_at(rotation_direction), delta * rotation_speed)
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	# APLICAR KNOCKBACK
	velocity += knockback

	# Reducir el knockback suavemente (fricción)
	knockback = knockback.move_toward(Vector3.ZERO, 50 * delta)
	move_and_slide()
	
	if not is_on_floor():
		state_machine.travel("Jump")
	else:
		var horizontal_velocity = Vector3(velocity.x,0,velocity.z)
		if horizontal_velocity.length() > 0.1:
			state_machine.travel("Run")
		else:
			state_machine.travel("Idle")
			

func collect_coin():
	GameManager.monedas_actuales +=1
	print("monedas Totales ",GameManager.monedas_actuales)
	
	#$AudioStreamPlayer()
	

func _on_deathplane_body_entered(body: Node3D) -> void:
	if body == self: 
		print("caiste")
		global_position=Vector3(0,3,0)
		


func tomar_daño(cantidad):
	GameManager.salud_jugador -=cantidad
	salud_cambiada.emit(GameManager.salud_jugador)
	print("salud restante:",GameManager.salud_jugador)
	
	if GameManager.salud_jugador <=0:
		print("Has muerto ")
		get_tree().reload_current_scene()
		
	
func recibir_empuje(fuerza_vector):
	print("¡RECIBÍ UN EMPUJE! Fuerza: ", fuerza_vector)
	knockback = fuerza_vector
