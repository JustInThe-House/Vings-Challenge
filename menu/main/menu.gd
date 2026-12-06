extends Control

#maybe keep track of menu state? not needed, but could be useful when adding additional menus. 
#though it would mean more complex button work.
@onready var animation_player := $AnimationPlayer

func _ready() -> void:
	$"Actions & Info/MainMenu/Play/Play".grab_focus.call_deferred()
	#$LevelsMenu.visible = false
	$SettingsMenu.visible = false
	
	if SaveManager.save_data.beat_game == true:
		$"Actions & Info/WinStar".visible = true
	else:
		$"Actions & Info/WinStar".visible = false
	
	if not SaveManager.save_data.first_time_playing:
		
		if not Universal.played_once:
			Music.set_song(load("res://music/Ving's Challenge.ogg"))
			Music.play()
			animation_player.play("titlecard")
			$"Actions & Info/ControlsText".visible = true
		else:
			if SaveManager.save_data.beat_game and not SaveManager.save_data.first_win:
				Music.set_song(load("res://music/Ving's Challenge.ogg"))
				animation_player.play("titlecard")
				SaveManager.save_data.first_win = true
			else:
				Music.set_song(load("res://music/Menu.ogg"))
				animation_player.play("finish")
			$"Actions & Info/ControlsText".visible = false
		Music.play()
	else:
		print("FIRST TIME")
		#$"Actions & Info/ControlsText".visible = false
		SaveManager.save_data.first_time_playing = false
		SaveManager.write_to_save()
		animation_player.play("finish_flash")
