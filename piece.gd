extends ColorRect

var arrastando := false
var offset_clique := Vector2.ZERO

func _ready() -> void:
	add_to_group("peca")
	z_index = 10

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			if get_global_rect().has_point(get_global_mouse_position()):
				arrastando = true
				offset_clique = global_position - get_global_mouse_position()
		else:
			arrastando = false

func _process(_delta: float) -> void:
	if arrastando:
		global_position = get_global_mouse_position() + offset_clique
