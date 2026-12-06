extends MainMenuButton

@export var scene: PackedScene

func press_button(_event: InputEvent) -> void:
	# restart room if  first room, otherwise set to first room
	Universal.game_unpaused.emit()
	# New loading screen is set up at level select, so this will set the restart to be the first room
	get_tree().change_scene_to_packed(Universal.loading_screen)
	
	
	
	#get_tree().reload_current_scene()
	
	
	#get_tree().change_scene_to_packed(scene)
	#$"../../../..".queue_free()
