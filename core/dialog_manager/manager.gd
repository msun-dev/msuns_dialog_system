class_name MDSDialogManager extends Node

# TODO: [BREAKING][ENCH] Shorten classnames: MDSDialogPlayer -> MDSPlayer, Dialogmanager -> Manager

@export var SignalBus: MDSManagerSignalBus
@export var DialogPlayer: MDSDialogPlayer

@export_category("Parameters")
@export_file var data_file : String = ""

var paraser: MDSParser 
var data   : MDSTypes.MDSData

func _init() -> void:	
	paraser = MDSParser.new()
	data    = null

func _ready() -> void:
	if SignalBus == null:
		push_error("There is no SignalBus! Give it back!")
	if DialogPlayer == null:
		push_error("There is no DialogPlayer! Give it back!")

	DialogPlayer.manager_signalbus = SignalBus

#region SETUP_FUNCTIONS

func set_layer(v: int) -> void:
	DialogPlayer.set_layer(v)

#endregion

#region PLAYER_CONTROLS

func clear_dialog() -> void:
	DialogPlayer.clear()
	pass

func play_dialog(id: int) -> void: # TODO:
	# User wants to play dialog. Let's spin up the show!
	pass

func pause_dialog() -> void: # TODO:
	pass

func stop_dialog() -> void: # TODO:
	pass

func skip_dialog() -> void: # TODO:
	pass

func load_dialog(filepath: String) -> void: # TODO:
	# User wants to swap datafile at runtime? Please!
	pass

#endregion
