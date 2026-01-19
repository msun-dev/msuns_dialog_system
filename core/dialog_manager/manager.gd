class_name MDSDialogManager extends Node

const TYPES = preload("res://addons/mds/core/utils/types/types.gd")

@onready var SignalBus = get_node("./SignalBus")

@export_category("Parameters")
@export_file var file_dialogs : String = ""
@export_file var file_chars   : String = ""
@export_category("Debug parameters")
@export var enabled_warnings  : bool   = true

var json_parser:  JSON    = null
var dialogs_data: Variant = null
var chars_data:   Variant = null


#region INITIALISATION

func _init() -> void:
	json_parser = JSON.new()

func _ready() -> void:
	var err = json_parser.parse(file_dialogs)
	if (err != OK):
		push_error("Error parsing file at line \"", json_parser.get_error_line(), "\"")	

	dialogs_data = json_parser.data
	for element in TYPES.Dialog.new(0).elements:
		
		match element.type:
			TYPE_ARRAY:
				#Process further
				pass
			_:
				#Process element
				pass

	#Parse dialog files:
		#Check if ok
		#Instance all char sprites?
		#Instance all audios?
	#Parse characters:
		#Check if ok

#endregion

#region ENCODING_DATA

func encode_dialog() -> void:
	pass

#endregion


#region PARSING_DATA



#endregion

#region PLAYING_DIALOG

func play_dialog(id: int) -> bool:
	if id in dialogs_data:
		return true
	return false
	
#endregion
