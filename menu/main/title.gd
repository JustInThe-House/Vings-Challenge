extends Label

var time := 0.0
@export var size_timespeed := 3.0

func _ready() -> void:
	$"../Actions & Info/MainMenu/Play".to_level_select.connect(_title_off)
	$"../Actions & Info/MainMenu/Settings".pressed.connect(_title_off)

	$"../SettingsMenu".menu_off.connect(_title_on)
	$"../LevelsMenu".menu_off.connect(_title_on)
	
func _process(delta: float) -> void:
	time += delta * size_timespeed
	scale = Vector2(1.0 + pow(cos(time),2)*0.3, 1.0 + pow(cos(time),2)*0.0625)
	rotation = sin(time)/8

func _title_off() -> void:
	visible = false

func _title_on() -> void:
	visible = true
	
