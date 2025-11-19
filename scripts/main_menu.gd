extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_nueva_partida_pressed():
	# Llama al GameManager para reiniciar las variables
	GameManager.reiniciar_juego()
	# Cambia a la escena del nivel
	get_tree().change_scene_to_file("res://Scenas/Main.tscn") 


func _on_button_pressed() -> void:
	get_tree().quit() # Cierra el juego
