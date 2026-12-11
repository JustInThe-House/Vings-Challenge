extends MainMenuButton

func press_button(_event: InputEvent) -> void:
		Universal.next_scene = "res://rooms/football/football.tscn"
		get_tree().change_scene_to_packed(Universal.loading_screen)

func back_button(_event: InputEvent) -> void:
	$"..".turn_menu_off()
