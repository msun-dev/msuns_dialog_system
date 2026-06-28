# TODO: In-Godot dialog editor
@tool
#@icon("") TODO: [ENCH]

class_name MDSDialogEditor extends EditorPlugin

const MainPanel = preload("res://addons/mds/core/dialog_editor/editor_gui.tscn"	)

var main_panel: Control

func _enable_plugin() -> void:
	main_panel = MainPanel.instantiate()
	EditorInterface.get_editor_main_screen().add_child(main_panel)
	_make_visible(false)

func _disable_plugin() -> void:
	if main_panel:
		main_panel.queue_free()

func _has_main_screen():
	return true

func _make_visible(visible):
	pass

func _get_plugin_name():
	return "MDS"

func _get_plugin_icon():
	return EditorInterface.get_editor_theme().get_icon("Node", "EditorIcons")
