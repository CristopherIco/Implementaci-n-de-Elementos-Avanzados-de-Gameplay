extends Control

@onready var coin_label = $HBoxContainer/ColorRect/CoinLabel
@onready var time_label = $HBoxContainer/ColorRect/TimeLabel
@onready var barra_vida = $HBoxContainer/ColorRect/ProgressBar
var time_elapsed = 0.0


	
	
func _process(delta):

	time_elapsed += delta
	time_label.text = "Tiempo: %.2f" % time_elapsed
	coin_label.text = "Monedas: %s" % GameManager.monedas_actuales
	
func _on_salud_cambiada(nueva_salud):
	barra_vida.value=nueva_salud
	
@onready var menu_pausa = $MenuPausa # Referencia al ColorRect

func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"): # "ui_cancel" es 'Esc' por defecto
		# Invierte el estado de pausa
		get_tree().paused = not get_tree().paused
		menu_pausa.visible = get_tree().paused


func _on_reanudar_pressed() -> void:
	# 1. Quita la pausa del juego
	get_tree().paused = false
	# 2. Oculta el menú (usando la variable que ya creamos)
	menu_pausa.visible = false


func _on_salir_menu_pressed() -> void:
	get_tree().paused = false
	# Cambia a la escena del menú principal
	get_tree().change_scene_to_file("res://MainMenu.tscn")
