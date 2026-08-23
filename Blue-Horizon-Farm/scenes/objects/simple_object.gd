@tool
extends StaticBody2D

@export_range(0, 3, 1) var size: int:
	set(value):
		size = value
		_update_sprite()

@export_enum("Bush", "Rock") var style: int:
	set(value):
		style = value
		_update_sprite()

@export var random: bool

@export_tool_button("Randomize", "Callable") var randomizer = randomize


func _ready() -> void:
	if random:
		size = randi_range(0, $Sprite2D.hframes - 1)
		style = [0, 1].pick_random()

	_update_sprite()


func _update_sprite() -> void:
	if not is_instance_valid($Sprite2D):
		return

	$Sprite2D.frame_coords = Vector2i(size, style)

	if is_instance_valid($CollisionShape2D):
		$CollisionShape2D.disabled = size < 2

	z_index = -1 if size < 2 else 0


func randomize() -> void:
	size = randi_range(0, $Sprite2D.hframes - 1)
	style = [0, 1].pick_random()

	_update_sprite()
