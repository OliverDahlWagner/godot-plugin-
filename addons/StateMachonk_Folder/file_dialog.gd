@tool
extends FileDialog
class_name file_dialog_picker

func _ready():
	file_mode = FileDialog.FILE_MODE_OPEN_DIR
	access = FileDialog.ACCESS_RESOURCES
	dir_selected.connect(_on_folder_selected)


func open_picker():
	popup_centered()


func _on_folder_selected(path):
	#print("Chosen folder: ", path)
	pass
