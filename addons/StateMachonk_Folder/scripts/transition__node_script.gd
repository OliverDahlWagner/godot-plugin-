extends Control
class_name transition_node_row


@export var from_label: Label
@export var to_label: Label


func _ready():
	#set_label_text("hello", "world")
	pass


func set_label_text(from_state: String, to_state: String) -> void:
	from_label.text = from_state
	to_label.text = to_state
