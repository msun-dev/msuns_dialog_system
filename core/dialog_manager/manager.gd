class_name MDSDialogManager extends Node

# TODO: [c] Hotswap dialogplayer styles

@export var SignalBus: MDSManagerSignalBus
@export var DialogPlayerScene: PackedScene

var DialogPlayer: MDSDialogPlayer
var parser: MDSParser 

func _init() -> void:	
	parser = MDSParser.new()

func _ready() -> void:
	if SignalBus == null:
		push_error("There is no SignalBus! Give it back!")
	if DialogPlayerScene == null:
		push_error("There is no DialogPlayer! Give it back!")
	
	DialogPlayer = DialogPlayerScene.instantiate()
	self.add_child(DialogPlayer)
	self.DialogPlayer.manager = self
	self.DialogPlayer.manager_signalbus = SignalBus

func load_data(filepath: String) -> void:
	# TODO: [e] Check if errors after parsing
	var data: MDSTypes.MDSData = parser.parse_data(filepath)
	self.DialogPlayer.load_mds_data(data)
	
# Player controls
func set_layer(v: int) -> void:
	self.DialogPlayer.set_layer(v)

func set_dialog(id: int) -> void:
	if (DialogPlayer.state == DialogPlayer.States.PLAYING):
		# TODO: [e] Bool overwrite to hot-swap dialog on the run (for set and play method also)
		printerr("Dialog is already playing, doing nothing")
		return
	self.DialogPlayer.set_dialog_by_id(id)

func play_dialog() -> void:
	self.DialogPlayer.play_dialog()

func set_and_play_dialog(id: int) -> void:
	self.set_dialog(id)
	self.play_dialog()

func clear_dialog() -> void:
	self.DialogPlayer.clear()

func dialog_pause() -> void:
	self.DialogPlayer.set_process(false)

func dialog_resume() -> void:
	self.DialogPlayer.set_process(true)

func dialog_skip() -> void:
	DialogPlayer.skip_dialog()
