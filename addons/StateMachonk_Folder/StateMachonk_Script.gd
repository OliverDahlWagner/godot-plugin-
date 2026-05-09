@tool
extends EditorPlugin


var panel: machonk_manager


func _enable_plugin(): # Add autoloads here. 
	pass 


func _disable_plugin(): # Remove autoloads here. 
	pass 


func _enter_tree(): 
	panel = preload("res://addons/StateMachonk_Folder/Machonk.tscn").instantiate() 
	EditorInterface.get_editor_main_screen().add_child(panel) 
	await get_tree().process_frame 
	#panel.set_anchors_preset(Control.PRESET_FULL_RECT) 
	panel.size_flags_vertical = Control.SIZE_EXPAND_FILL 
	panel.size_flags_vertical = Control.SIZE_EXPAND_FILL 
	panel.hide() 
	
	panel.queue_redraw()
	EditorInterface.get_editor_main_screen().queue_redraw()


func _exit_tree(): # Clean-up of the plugin goes here. 
	pass 


func _has_main_screen(): 
	return true 


func _make_visible(visible): 
	panel.visible = visible 


func _get_plugin_name(): 
	return "StateMachonk" 


func _get_plugin_icon(): 
	return EditorInterface.get_editor_theme().get_icon("GraphEdit", "EditorIcons") 
