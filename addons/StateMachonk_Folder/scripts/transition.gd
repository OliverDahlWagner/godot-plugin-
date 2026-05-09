@tool
extends Node
class_name transition


@export var from_state: String
@export var to_state: String
@export var callable_name: String


func _init(f_state: String, t_state: String, c_name: String) -> void:
	from_state = from_state
	t_state = to_state
	callable_name = c_name
