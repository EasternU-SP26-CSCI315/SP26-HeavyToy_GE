extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup_level()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _setup_level() -> void:
	var enemies = $Level.get_node_or_null("badies")
	if enemies:
		for Orc in badies.get_children():	
			Orc.player_died.connect(_on_player_died)


#----- signal handlers
func _on_player_died():
	print("player Killed")
