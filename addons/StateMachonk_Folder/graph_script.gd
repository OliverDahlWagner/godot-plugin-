@tool
extends GraphEdit
class_name graph_edit_view

@export var id: int
@export var state_machine_node: state_machine_graph_node

func _ready() -> void:
	await get_tree().process_frame
	#look_at()
	

func _on_connection_request(from_node, from_port, to_node, to_port):
	connect_node(from_node, from_port, to_node, to_port)


func set_state_machine_node(state_m_node: state_machine_graph_node):
	state_machine_node = state_m_node
	look_at()

			
func look_at():
	var node_pos = state_machine_node.position_offset
	scroll_offset = node_pos - size / 2.0
	
	arrange_nodes()
	#connection_request.connect(_on_connection_request)


func set_id(num: int):
	id = num


func set_visibility(visi: bool) -> void:
	visible = visi
