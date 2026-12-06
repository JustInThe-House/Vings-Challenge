extends MainMenuButton


func press_button(_event: InputEvent) -> void:
		Universal.next_scene = "res://rooms/spoopy/spoopy.tscn"
		get_tree().change_scene_to_packed(Universal.loading_screen)
