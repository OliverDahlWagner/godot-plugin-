@tool
extends Button
class_name row_item


signal sm_tab_pressed(sm_tab)
@export var row_item_label: Label



@export var id: int
@export var state_name: String

func _ready():
	pass


func row_tab_setup(num: int, state_name: String):
	#set_id(num)
	set_state_tab_name(state_name)
	set_row_name(state_name)


func set_id(num: int) -> void:
	id = num


func set_state_tab_name(state_name_given: String) -> void:
	state_name = state_name_given


func set_row_name(row_name: String):
	row_item_label.text = row_name
	

func _on_pressed():
	sm_tab_pressed.emit(self)


func _set_button_disabled(availibility: bool) -> void:
	disabled = availibility
