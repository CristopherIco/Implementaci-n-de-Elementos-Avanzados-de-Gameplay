@tool # <-- Esto permite que corra en el editor
extends MeshInstance3D

func _process(delta):
	# Obtenemos el tiempo total del juego/editor
	var current_time = Time.get_ticks_msec() / 1000.0
	
	# 1. Intentamos obtener el material de 'material_override'
	var mat: ShaderMaterial = material_override
	
	# 2. Si 'material_override' está vacío, buscamos el material base DENTRO del mesh
	#    (Y comprobamos que 'mesh' exista)
	if not mat and mesh:
		# 
		# --- ¡ESTA ES LA LÍNEA CORREGIDA! ---
		# 
		mat = mesh.surface_get_material(0) # 0 es el primer (y único) material del plano
	
	# 3. Si encontramos un ShaderMaterial en CUALQUIERA de los dos slots...
	if mat is ShaderMaterial:
		# ...le pasamos el tiempo.
		mat.set_shader_parameter("time", current_time)
