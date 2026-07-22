extends Control

const ROOFTOP_SCENE = "res://Node2D.tscn"
const STREET_SCENE = "res://Football field.tscn"

func _ready() -> void:
	pass

func _on_Rooftop_pressed() -> void:
	var _err = get_tree().change_scene(ROOFTOP_SCENE)

func _on_Football_field_pressed() -> void:
	var _err = get_tree().change_scene(STREET_SCENE)
