class_name MDSDialogManager extends Node

const TYPES = preload("res://addons/mds/core/utils/types/types.gd")

@onready var SignalBus = get_node("./SignalBus")

@export_category("Parameters")
@export_file var data_file : String = ""

var data: MDSTypes.MDSData

func _init() -> void:
	pass

func initialise_dialogs() -> void:
	pass

func play_dialog(id: int) -> void:
	pass
