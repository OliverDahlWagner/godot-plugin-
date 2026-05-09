@tool
extends Node
class_name sm_building_node


@export var id: int
@export var state_name: String
@export var is_state_machine: bool
@export var to_transitions: Array[sm_building_node] = []
@export var is_start_state: bool = false


func _set_building_node_id(the_id: int) -> void:
	id = the_id
