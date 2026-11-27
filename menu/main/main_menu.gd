extends VBoxContainer

@onready var last_focus: MainMenuButton = $Play/Play

var left_pressed := false
var right_pressed := false
var up_pressed := false
var down_pressed := false

func _ready() -> void:
	$Play/Play.to_level_select.connect(_menu_off)
	$Settings/Settings.pressed.connect(_menu_off)
	
	$"../../SettingsMenu/PanelContainerDefault5/Back".pressed.connect(_menu_on)

	
func _menu_off() -> void:
	last_focus = get_viewport().gui_get_focus_owner()
	print(last_focus)
	visible = false

func _menu_on() -> void:
	visible = true
	last_focus.grab_focus.call_deferred()
