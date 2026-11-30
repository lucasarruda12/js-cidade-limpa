extends ColorRect

const COR_PADRAO = Color(0.25, 0.25, 0.25) # Cinza
const COR_HOVER = Color(0.2, 0.7, 0.3)   # Verde

func _ready() -> void:
	color = COR_PADRAO

func _process(_delta: float) -> void:
	var encostando := false
	for peca in get_tree().get_nodes_in_group("peca"):
		if peca is Control and get_global_rect().intersects(peca.get_global_rect()):
			encostando = true
			break
	
	color = COR_HOVER if encostando else COR_PADRAO
