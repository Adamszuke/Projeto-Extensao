extends Control

const LEVEL_SCENE := "res://scenes/levels/level.tscn"

@onready var play_button: Button = %PlayButton
@onready var quit_button: Button = %QuitButton

func _ready() -> void:
	play_button.pressed.connect(_on_play_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	# Foco inicial permite navegar com teclado/controle
	play_button.grab_focus()
	# Botão sair não faz sentido em export web
	quit_button.visible = not OS.has_feature("web")

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file(LEVEL_SCENE)

func _on_quit_pressed() -> void:
	get_tree().quit()
