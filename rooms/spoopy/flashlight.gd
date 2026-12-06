extends SpotLight3D

@onready var base := $".."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#top_level = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_rotation = base.global_rotation
	#global_position = base.global_position - Vector3(0,-0.5,0)
	pass
