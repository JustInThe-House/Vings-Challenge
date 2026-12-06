extends Room

func _ready() -> void:
	super._ready()
	Music.set_song(load("res://music/Ving's Challenge.ogg"))
	Music.play()

func _process(_delta: float) -> void:
	var distance: float = player.position.distance_to(ving.position)
	if distance < CRT_effect_distance and SaveManager.save_data.shaders:
		CRT.material.set("shader_parameter/alpha", 0.6 * (1 - distance/CRT_effect_distance))
		CRT.material.set("shader_parameter/vinnette_outer_radius", 0.2 + 0.5 * (distance/CRT_effect_distance))
	else:
		CRT.material.set("shader_parameter/alpha", 0.0)
		pass
