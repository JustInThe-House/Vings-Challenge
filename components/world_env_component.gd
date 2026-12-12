@tool
class_name WorldEnvironmentComponent extends WorldEnvironment

signal world_vision_changed

@export var world_vision := false:
	set(value):
		world_vision = value
		world_vision_changed.emit()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	world_vision_changed.connect(_on_world_vision_changed)
	if not Engine.is_editor_hint():
		environment.fog_enabled = true

func _on_world_vision_changed() -> void:
	if world_vision:
		environment.fog_enabled = true
	else:
		environment.fog_enabled = false
	
