@tool
extends Control
class_name machonk_manager

var id_counter = 0


@export_category("State Machine Row")
@export var state_machine_row_list: Array[state_machine_row] = []
@export var state_machine_scenes: Array[sm_building_node] = []
@export var current_state_machine_row: state_machine_row
@export var current_state_machine_row_id: int # SAME AS THE ROW


@onready var sm_container = $"Sections/Statemachines/Current state machine list/SMContainer"

@onready var state_machine_input = $"button inputs/StateMachineInput"
@onready var state_input = $"button inputs/StateInput"

@onready var state_machine_row_scene = preload("res://addons/StateMachonk_Folder/nodes/state_machine_row.tscn")


#@onready var graph_editor = $HBoxContainer/GraphEditor


@onready var graph_edit: GraphEdit = $HBoxContainer/GraphEditor/GraphEdit
@onready var graph_editor = $Sections/GraphEditor
@onready var start: Button = $start


@onready var file_dialog: file_dialog_picker = $FileDialog
@onready var select_folder_scene: select_folder = $"Sections/Statemachines/Statemachine folder/SelectFolderScene"
@onready var sm_folder = $"Sections/Statemachines/Statemachine folder/SM_Folder"


@onready var script_dialog: script_dialog_picker = $"script dialog"



@onready var transition_container: VBoxContainer = $Sections/Transitions/transition_container



func _ready():
	pass
	#var id = get_a_id()
	#print(id)
	#create_state_machine("Base", id)
	#create_sm_tab("Base", id)

var frame_counter := 0

func _process(delta):
	display_transitions()
	

func _on_create_state_machine_button_pressed():
	if state_machine_input.text != "":
		var id = get_a_id()
		print(id)
		#create_state_machine(state_machine_input.text, id)
		#create_sm_tab(state_machine_input.text, id)
		clear_input(state_machine_input)


func _on_create_state_button_pressed():
	if state_input.text != "":
		print(state_input.text)
		#var state_node: state_graph_node = state_scene.instantiate()
		#state_node.creating(state_input.text, false)
		#current_graph_editor.add_child(state_node)   # this needs to be updated
		clear_input(state_input)


func clear_input(input: LineEdit) -> void:
	input.clear()
	

func create_sm_tab(state_machine_tab_items: Array[row_item], state_machine_name: String, state_machine_id: int) -> void:
	#var new_row: row_item = row_item_scene.instantiate()
	#sm_container.add_child(new_row)
	#new_row.row_setup(state_machine_id, state_machine_name)
	#if state_machine_id == 0:
		#new_row._set_button_availability(false)
	#new_row.row_pressed.connect(_on_sm_tab_pressed)
	#state_machine_tab_items.append(new_row)
	pass


func first_setup(sm_name: String, id: int) -> void:
	#var state_machine_node: state_machine_graph_node = state_machine_scene.instantiate()
	#state_machine_node.creating(sm_name, id)
	#current_graph_editor.add_child(state_machine_node)
	#current_graph_editor.set_state_machine_node(state_machine_node)
	pass


func get_a_id() -> int:
	var new_id = id_counter
	id_counter += 1
	return new_id
	

func _on_sm_tab_pressed( id: int) -> void:
	print("Pressed:", id)
	for child: graph_edit_view in graph_editor.get_children():
		if child.id == id:
			child.visible = true
			#current_graph_editor = child
			#current_graph_editor.look_at()
		else: 
			child.visible = false
	
	for child: row_item in sm_container.get_children():
		if child.id == id:
			child.disabled = true
		else:
			child.disabled = false
			
			
func _on_select_folder_pressed():
	file_dialog.open_picker()


func _on_file_dialog_dir_selected(dir):
	select_folder_scene.path_label.text = dir
	create_state_machine_list_2(dir)


func create_state_machine_list_2(dir):
	for folder in DirAccess.get_directories_at(dir):
		create_sm_list_row(folder)
		var folder_path = dir.path_join(folder)
		var scene_path = find_scene_in_folder(folder_path)
		if scene_path == "":
			continue
		var packed: PackedScene = load(scene_path)
		if packed == null:
			continue
		var state_machine_scene: sm_building_node = packed.instantiate()
		state_machine_scenes.append(state_machine_scene)
		if scene_path != "":
			pass
	print(state_machine_scenes.size())
	assign_sm_row_ids()

	for index: int in state_machine_row_list.size():
		sm_parser(index)
		state_machine_row_list[index].set_statemachine_ids()
	
	_setup_first_state_machine_row()


func find_scene_in_folder(folder_path: String) -> String:
	for file in DirAccess.get_files_at(folder_path):
		if file.get_extension() == "tscn":
			return folder_path.path_join(file)
	return ""


func create_sm_list_row(folder):
	var new_row: state_machine_row = state_machine_row_scene.instantiate()
	new_row.row_pressed.connect(_pressed_state_machine_row)
	sm_folder.add_child(new_row)
	new_row.set_row_name(folder.get_basename())
	new_row.set_state_machine_tab_container(sm_container)
	new_row.set_graph_editor_node(graph_editor)
	state_machine_row_list.append(new_row)


func _setup_first_state_machine_row() -> void:
	assign_ids(state_machine_row_list[0])
	state_machine_row_list[0].disabled = true
	#change_sm_view_after_creating(0)
	current_state_machine_row = state_machine_row_list[0]
	_set_visibility_for_initial_setup(state_machine_row_list[0])
	#state_machine_row_list[0].set_statemachine_ids()
	state_machine_row_list[0].holder_name()


func _set_visibility_for_initial_setup(compare_row: state_machine_row) -> void:
	for sm_row: state_machine_row in state_machine_row_list:
		if sm_row == compare_row:
			sm_row.set_state_machine_tab_visibility(true)
			#sm_row.set_state_machine_editor_visibility(true)
		else:
			sm_row.set_state_machine_tab_visibility(false)
			#sm_row.set_state_machine_editor_visibility(false)


func _pressed_state_machine_row(node: state_machine_row):
	current_state_machine_row_id = node.id
	
	### Deactive NOT current row
	_deactive_not_current_rows()
	###
	
	### active current row
	_active_current_row()
	###
	
	
	assign_ids(node)	# currently dont know how im using this
	for row: state_machine_row in state_machine_row_list:
		if row.id == current_state_machine_row_id:
			row.disabled = true
			current_state_machine_row = row
			print("THE ROW ID :::::", current_state_machine_row_id)
			row.set_state_machine_tab_visibility(true)
			row.set_state_machine_editor_visibility(true)
		else:
			row.disabled = false
			row.set_state_machine_tab_visibility(false)
			row.set_state_machine_editor_visibility(false)


func _deactive_not_current_rows() -> void:
	for row: state_machine_row in state_machine_row_list:
		if row.id != current_state_machine_row_id:
			row._clear_state_machine_tabs()


func _active_current_row() -> void:
	for row: state_machine_row in state_machine_row_list:
		if row.id == current_state_machine_row_id:
			pass
	

func sm_parser(index: int) -> void:
	var building_node_id: int = 0
	
	if state_machine_scenes[index].is_state_machine:
		assign_ids(state_machine_scenes[index])
		
	
	if state_machine_scenes[index].is_state_machine:
		state_machine_row_list[index].set_state_machine_tab_visibility(true)
		state_machine_row_list[index].create_state_machine_tab(state_machine_scenes[index].state_name)
		state_machine_scenes[index]._set_building_node_id(state_machine_scenes[index].id)
		var graph_node_for_this_sm: graph_edit_view = state_machine_row_list[index].create_state_machine_graph(state_machine_scenes[index].state_name, state_machine_scenes[index].id, state_machine_scenes[index])
		building_node_id += 1
		sm_parser_for_children(state_machine_scenes[index], graph_node_for_this_sm, state_machine_row_list[index])
		
	for state: sm_building_node in state_machine_scenes[index].get_children():
		if state.is_state_machine:
			state_machine_row_list[index].set_state_machine_tab_visibility(true)
			state_machine_row_list[index].create_state_machine_tab(state.state_name)
			state_machine_scenes[index]._set_building_node_id(state.id)
			var graph_node_for_this_sm: graph_edit_view = state_machine_row_list[index].create_state_machine_graph(state.state_name, state.id, state)
			print("-----------------------------")
			print("currently here")
			for child in graph_node_for_this_sm.get_children():
				if child.get_script() == state_machine_graph_node:
					print(child.name)
			print("-----------------------------")
			sm_parser_for_children(state, graph_node_for_this_sm, state_machine_row_list[index])
			building_node_id += 1


func sm_parser_for_children(state_machine: sm_building_node, graph_editor: graph_edit_view, sm_row: state_machine_row) -> void:
	var graph_node: state_machine_graph_node = null
	for child in graph_editor.get_children():
		if child.get_script() == state_machine_graph_node:
			graph_node = child
			
	for child_state: sm_building_node in state_machine.get_children():
		if child_state.is_state_machine:
			var sm_graph = sm_row.create_state_machine_graph_single(child_state, graph_editor, child_state.id)
			graph_editor.connect_node(graph_node.name, 0, sm_graph.name, 0)
		else:
			var s_graph = sm_row.create_state_state_graph(child_state, graph_editor)
			graph_editor.connect_node(graph_node.name, 0, s_graph.name, 0)


func assign_ids(node: Node, num: int = 0): # recursion type shii very nice
	var int_id: int = num
	
	if node is sm_building_node:
		if node.is_state_machine:
			node.id = int_id
			int_id += 1
	
	for child in node.get_children():
		if child is sm_building_node:
			if child.is_state_machine:
				assign_ids(child, int_id)


func assign_sm_row_ids() -> void:
	var int_id: int = 0
	for row: state_machine_row in state_machine_row_list:
		row.id = int_id
		int_id += 1


@onready var TransitionRowScene = preload("res://addons/StateMachonk_Folder/nodes/transition _node.tscn")
func display_transitions() -> void:

	frame_counter += 1
	
	if frame_counter % 30 != 0:
		return
	
	if transition_container:
		if transition_container.get_children().size() != 0 :
			for child in transition_container.get_children():
				child.queue_free()

	if current_state_machine_row != null:
		#print("----------------------")
		for child in current_state_machine_row.current_graph_editor.get_children():
			if child.get_script() == state_graph_node:
				#print(child.sm_node.state_name)
				var trans: transition_node_row = TransitionRowScene.instantiate()
				if child.sm_node.to_transitions.size() != 0:
					trans.set_label_text(child.sm_node.state_name, child.sm_node.to_transitions[0].state_name)
					transition_container.add_child(trans)
			if child.get_script() == state_machine_graph_node:
				#print(child.sm_node.state_name)
				var trans: transition_node_row = TransitionRowScene.instantiate()
				if child.sm_node.to_transitions.size() != 0:
					trans.set_label_text(child.sm_node.state_name, child.sm_node.to_transitions[0].state_name)
					transition_container.add_child(trans)
		#print("----------------------")


@onready var from_state_text: TextEdit = $Sections/Transitions/Backgorund/from_state_text
@onready var to_state_text: TextEdit = $Sections/Transitions/Backgorund/to_state_text
func _on_create_transition_button_pressed():
	if from_state_text.text == "" or to_state_text.text == "":
		return
	for child in current_state_machine_row.current_graph_editor.get_children():
		if child.get_script() == state_graph_node and child.sm_node.state_name == from_state_text.text:
			for to_child in current_state_machine_row.current_graph_editor.get_children():
				if to_child.get_script() == state_graph_node and to_child.sm_node.state_name == to_state_text.text:
					child.sm_node.to_transitions.append(to_child.sm_node)
				if to_child.get_script() == state_machine_graph_node and to_child.sm_node.state_name == to_state_text.text:
					child.sm_node.to_transitions.append(to_child.sm_node)				
	from_state_text.text = ""
	to_state_text.text = ""

	
@onready var script_dir_label: select_folder = $"Sections/Statemachines/State Folder/script_dir_label"	
func _on_script_dialog_dir_selected(dir):
	script_dir_label.path_label.text = dir
	# <== make a function to display the available scripts
	

func _on_select_script_button_pressed():
	script_dialog.open_picker()
