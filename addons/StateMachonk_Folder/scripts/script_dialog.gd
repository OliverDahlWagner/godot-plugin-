@tool
extends FileDialog
class_name script_dialog_picker

func _ready():
	file_mode = FileDialog.FILE_MODE_OPEN_DIR
	access = FileDialog.ACCESS_RESOURCES


func open_picker():
	popup_centered()
