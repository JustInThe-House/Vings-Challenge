extends Room

@onready var crt_effect := 0.2

func _ready() -> void:
	CRT.material.set("shader_parameter/alpha", crt_effect)


func _process(delta: float) -> void:
	pass
		
