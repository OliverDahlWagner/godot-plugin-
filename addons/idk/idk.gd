@tool
extends EditorPlugin


func _enable_plugin():
	# Add autoloads here.
	pass


func _disable_plugin():
	# Remove autoloads here.
	pass


func _enter_tree():
	plugin_control = preload(".tscn").instantiate()
	EditorInterface.get_editor_main_screen().add_child(plugin_control)
	plugin_control.hide()


func _exit_tree():
	# Clean-up of the plugin goes here.
	pass


#--------
var plugin_control


func _has_main_screen():
	return true


func _make_visible(visible):
	plugin_control.visible = visible


func _get_plugin_name():
	return "My Super Cool Plugin 3000"


func _get_plugin_icon():
	return EditorInterface.get_editor_theme().get_icon("Node", "EditorIcons")
