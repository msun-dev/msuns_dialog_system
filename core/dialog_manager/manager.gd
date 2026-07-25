class_name MDSDialogManager extends Node

# TODO: [eb] Shorten classnames: MDSDialogPlayer -> MDSPlayer, Dialogmanager -> Manager
# TODO: [ce] Loading by file

@export var SignalBus: MDSManagerSignalBus
@export var DialogPlayer: MDSDialogPlayer

var parser: MDSParser 
var data  : MDSTypes.MDSData

func _init() -> void:	
	parser = MDSParser.new()
	data    = null

func _ready() -> void:
	if SignalBus == null:
		push_error("There is no SignalBus! Give it back!")
	if DialogPlayer == null:
		push_error("There is no DialogPlayer! Give it back!")

	DialogPlayer.manager = self
	DialogPlayer.manager_signalbus = SignalBus
	
	#data = parser.parse_data(data_file)
	
#region SETUP_FUNCTIONS

func set_layer(v: int) -> void:
	DialogPlayer.set_layer(v)

#endregion

#region PLAYER_CONTROLS

func clear_dialog() -> void:
	DialogPlayer.clear()
	pass

func play_dialog(id: int) -> void:
	if (DialogPlayer.state == DialogPlayer.States.PLAYING):
		printerr("Dialog is already playing, doing nothing")
		return
	DialogPlayer.set_dialog(data.get_dialog(id))
	DialogPlayer.play_dialog()
	pass

func dialof_pause() -> void: # TODO:
	DialogPlayer.set_process(false)

func dialog_resume() -> void:
	DialogPlayer.set_process(true)

func dialog_stop() -> void: # TODO:
	pass

func dialog_skip() -> void: # TODO:
	pass

func load_dialog(filepath: String) -> void:
	# TODO:
	data = parser.parse_data(filepath)
