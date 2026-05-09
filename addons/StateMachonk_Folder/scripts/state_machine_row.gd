@tool
extends Button
class_name state_machine_row


@onready var row_item_scene = preload("res://addons/StateMachonk_Folder/nodes/row_item.tscn")
@onready var state_machine_scene = preload("res://addons/StateMachonk_Folder/nodes/state_machine_node.tscn")
@onready var graph_edit_scene = preload("res://addons/StateMachonk_Folder/nodes/graph_edit.tscn")
@onready var state_graph_scene = preload("res://addons/StateMachonk_Folder/nodes/state_node.tscn")

@export_category("State Machine Tab and view_editor")
@export var current_tab_editor_int: int = 0
@export var current_state_machine: int = 0
@export var current_graph_editor: graph_edit_view


signal row_pressed(sender: Node)
@onready var row_item_label = $RowItemLabel

@export var id: int
@export var state_name: String


@export_category("Current Selected options")
@export var current_state_viewing_id: int
@export var state_machines: Array[row_item]
@export var edit_graphs: Array[graph_edit_view]
@export var holding_container: VBoxContainer = null
@export var graph_editors: VBoxContainer = null

func _ready():
	pass


func row_setup(num: int, state_name: String):
	set_state_machine_id(num)
	set_state_name(state_name)
	set_row_name(state_name)


func set_state_machine_id(num: int) -> void:
	id = num


func set_state_name(state_name: String) -> void:
	state_name = state_name


func set_row_name(row_name: String):
	row_item_label.text = row_name


func _on_pressed():
	row_pressed.emit(self)
	holder_name()


func set_state_machines(sm: Array[row_item]) -> void:
	state_machines = sm
	

func set_graph_edits(array_of_graph: Array[graph_edit_view]) -> void:
	edit_graphs = array_of_graph


func set_current_state_viewing_id(id: int) -> void:
	current_state_viewing_id = id


func set_state_machine_tab_visibility(is_visible: bool) -> void:
	for state: row_item in state_machines:
		state.visible = is_visible


func set_state_machine_editor_visibility(is_visible: bool) -> void:
	print("JSUT CJECKING THE FUCKING SIZE, ", graph_editors.get_children())
	for edit_graph in graph_editors.get_children():
		edit_graph.visible = is_visible


func set_state_machine_tab_container(container: VBoxContainer) -> void:
	holding_container = container


func print_state_machine_size():
	print("SIZE: ", state_machines.size())


func print_the_numbers() -> void:
	print("Print current statemachine, an int :::::", current_state_machine)
	print("Print current editor               :::::", current_graph_editor)
	print("Print editor count                 :::::", edit_graphs.size())
	print("Print statemachine array size      :::::", state_machines.size())
	for sm in state_machines:
		print(sm.id)


func holder_name() -> void:
	var sm_tab_map := {}
	var test_var = null
	for sm_row_item: row_item in state_machines:
		sm_tab_map[sm_row_item.state_name] = sm_row_item
	for child: graph_edit_view in graph_editors.get_children():
		if sm_tab_map.has(child.state_machine_node.state_machine_name) and child.id == current_state_viewing_id:
			test_var = child
			child.visible = true
			child.look_at()
			current_graph_editor = child   ### <----
		else:
			child.visible = false
	
	for sm_tab: row_item in state_machines:
		if sm_tab.id == current_state_viewing_id:
			sm_tab.disabled = true
		else:
			sm_tab.disabled = false
	
	#test_var.look_at()
	print("fff")
	

func set_graph_editor_node(graph_holder_node: VBoxContainer) -> void:
	graph_editors = graph_holder_node
	if graph_editors != null:
		print("GRAPH THING WORKED")


func set_initial_sm_tab_and_editor() -> void:
	var sm_tab_map := {}
	
	for sm_row_item: row_item in state_machines:
		sm_tab_map[sm_row_item.state_name] = sm_row_item
		
	for child: graph_edit_view in graph_editors.get_children():
		child.look_at()
		if sm_tab_map.has(child.state_machine_node.state_machine_name) and child.id == current_state_viewing_id:
			child.visible = true
		else:
			child.visible = false
	
	for sm_tab: row_item in state_machines:
		if sm_tab.id == current_state_viewing_id:
			sm_tab.disabled = true
		else:
			sm_tab.disabled = false


func _on_sm_tab_pressed(sm_tab_but: row_item) -> void:
	for sm_tab: row_item in state_machines:
		if sm_tab.id == sm_tab_but.id:
			current_state_viewing_id = sm_tab.id
	holder_name()
################################################
################################################


func create_state_machine_tab(state_machine_name: String) -> void:
	var state_machine_tab_item: row_item = row_item_scene.instantiate()
	state_machine_tab_item.sm_tab_pressed.connect(_on_sm_tab_pressed)
	state_machine_tab_item.row_tab_setup(0, state_machine_name)  ## currently id is not being set, just 0 for now
	state_machines.append(state_machine_tab_item)
	#state_machine_tab_item.row_setup(0, state_machine_name)
	holding_container.add_child(state_machine_tab_item)
	
	
func create_state_machine_graph(sm_name: String, id: int, sm_node: sm_building_node) -> graph_edit_view:
	
	print("------------")
	print("creating graph id")
	print(id)
	print("------------")
	
	var state_machine_node_1: state_machine_graph_node = state_machine_scene.instantiate()
	state_machine_node_1.creating(sm_name, id, sm_node)
	var state_machine_node_2: state_machine_graph_node = state_machine_scene.instantiate()
	state_machine_node_2.creating(sm_name, id, sm_node)
	var new_graph_view: graph_edit_view = graph_edit_scene.instantiate()
	new_graph_view.set_id(id)
	new_graph_view.set_state_machine_node(state_machine_node_1)
	new_graph_view.add_child(state_machine_node_1)
	graph_editors.add_child(new_graph_view)
	if id == 0:
		current_graph_editor = new_graph_view
	edit_graphs.append(new_graph_view)
	#change_sm_view_after_creating(current_graph_editor.id)
	return new_graph_view


func create_state_state_graph(sm_build_state: sm_building_node, graph_editor: graph_edit_view) -> state_graph_node:
	var state_node: state_graph_node = state_graph_scene.instantiate()
	state_node.creating(sm_build_state.state_name, false, sm_build_state)
	graph_editor.add_child(state_node)
	return state_node


func create_state_machine_graph_single(sm_build_state: sm_building_node, graph_editor: graph_edit_view, sm_id: int) -> state_machine_graph_node:
	var state_node: state_machine_graph_node = state_machine_scene.instantiate()
	state_node.creating(sm_build_state.state_name, sm_id, sm_build_state)
	graph_editor.add_child(state_node)
	return state_node


func change_sm_view_after_creating(id: int):
	for child: graph_edit_view in graph_editors.get_children():
		if child.id == id:
			child.visible = true
			#current_graph_editor = child
			#current_graph_editor.look_at()
		else: 
			child.visible = false


func _clear_state_machine_tabs() -> void:
	for remove_row_item: row_item in holding_container.get_children():
		remove_row_item.visible = false


func set_statemachine_ids() -> void:
	for index: int in state_machines.size():
		state_machines[index].set_id(index)
		#print("STATEMACHINE ID ;;;; ", state_machines[index].state_name)
		#print("STATEMACHINE ID ;;;; ", state_machines[index].id)
