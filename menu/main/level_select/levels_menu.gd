extends GridContainer
# could set button names based on panel names, in case i change things

@onready var last_focus: MainMenuButton = $Back

signal menu_off

var left_pressed := false
var right_pressed := false
var up_pressed := false
var down_pressed := false

func _ready() -> void:
	$"../Actions & Info/MainMenu/Play".to_level_select.connect(_on_play_pressed)
	$Back.pressed.connect(turn_menu_off)

func turn_menu_off() -> void:
	last_focus = get_viewport().gui_get_focus_owner()
	print(last_focus)
	visible = false
	menu_off.emit()

func _on_play_pressed() -> void:
	visible = true
	last_focus.grab_focus.call_deferred()
	pass # Replace with function body.
