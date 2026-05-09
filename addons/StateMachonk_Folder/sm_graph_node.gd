@tool
extends GraphNode
class_name state_machine_graph_node

@export var id: int

@export var state_machine_name: String = "null"

@export var sm_node: sm_building_node = null


func _ready():
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.057, 0.367, 0.542, 1.0)
	add_theme_stylebox_override("titlebar", style)
	call_deferred("_setup_slots")


func creating(string_name: String, num: int, building_node: sm_building_node) -> void:
	state_machine_name = string_name
	title = state_machine_name
	id = num
	sm_node = building_node


func _setup_slots():
	var i = 0
	for child in get_children():
		if child is Label:
			set_slot(i, true, 0, Color.WHITE, true, 0, Color.WHITE)
			i += 1
	
