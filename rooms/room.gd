class_name Room extends Node3D

@onready var plushies := %Plushies
var plushies_collected: int = 0
var total_plushies: int
@export var next_scene: PackedScene
@onready var plushies_left_text := %PlushiesLeft
@onready var CRT: ColorRect = %CRT
@export var CRT_effect_distance := 80.0
@export var ving: Node3D
@export var player: Node3D

func _ready() -> void:
	total_plushies = plushies.get_child_count()
	
	Game.plushie_collected.connect(_on_plushie_collected)
	plushies_left_text.text = "Plushies Left: " + str(total_plushies - plushies_collected)

func _on_plushie_collected() -> void:
	plushies_collected += 1
	plushies_left_text.text = "Plushies Left: " + str(total_plushies - plushies_collected)
	if ving and player:
		ving.fury = 1.0 - (float(total_plushies - plushies_collected)/float(total_plushies))
	if total_plushies == plushies_collected:
		print(plushies_collected)
		if next_scene:
			get_tree().change_scene_to_packed(next_scene)

func _unhandled_input(event: InputEvent) -> void:
	if Game.state == Game.GameState.ACTIVE and event.is_action_pressed("pause"):
		var pause_menu = preload("res://menu/pause/pause_menu.tscn").instantiate()
		Universal.game_paused.emit()
		add_child(pause_menu)
