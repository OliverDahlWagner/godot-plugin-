@tool
extends GraphNode
class_name state_graph_node


@export var state_name: String = "null"
@export var is_start_state: bool = false
@export var sm_node: sm_building_node = null


func _ready():
	var style = StyleBoxFlat.new()
	if sm_node.is_start_state == true:
		style.bg_color = Color(0.697, 0.0, 0.608, 1.0)
	else:
		style.bg_color = Color(0.102, 0.498, 0.114, 1.0)
	
	add_theme_stylebox_override("titlebar", style)
	call_deferred("_setup_slots")


func creating(string_name: String, start_state: bool, building_node: sm_building_node) -> void:
	state_name = string_name
	is_start_state = start_state
	
	title = state_name
	sm_node = building_node
	

func _setup_slots():
	var i = 0

	for child in get_children():
		if child is Label:
			set_slot(i, true, 0, Color.WHITE, true, 0, Color.WHITE)
			i += 1	
