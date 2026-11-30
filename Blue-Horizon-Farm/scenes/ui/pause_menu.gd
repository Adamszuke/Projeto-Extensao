extends CanvasLayer

const MAIN_MENU_SCENE := "res://scenes/ui/main_menu.tscn"

@onready var resume_button: Button = %ResumeButton
@onready var main_menu_button: Button = %MainMenuButton
@onready var quit_button: Button = %QuitButton

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	resume_button.pressed.connect(_set_paused.bind(false))
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	quit_button.pressed.connect(get_tree().quit)
	quit_button.visible = not OS.has_feature("web")

func _unhandled_input(event: InputEvent) -> void:
	# Esc já vem mapeado como ui_cancel
	if event.is_action_pressed("ui_cancel"):
		_set_paused(not get_tree().paused)
		get_viewport().set_input_as_handled()

func _set_paused(value: bool) -> void:
	get_tree().paused = value
	visible = value
	if value:
		resume_button.grab_focus()

func _on_main_menu_pressed() -> void:
	# Despausar antes de trocar de cena, senão o menu inicial nasce congelado
	get_tree().paused = false
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)
