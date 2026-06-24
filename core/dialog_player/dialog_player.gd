class_name MDSDialogPlayer extends CanvasLayer

@export var textwindow: RichTextLabel
@export var avatar: TextureRect
@export var cooldown: Timer
@export var animations: AnimationPlayer

@export_category("Audio trigger parameters")
@export var audible_chars: Array[String]

var manager_signalbus: MDSManagerSignalBus
var current_dialog: MDSTypes.Dialog = null
var current_sentence: MDSTypes.Sentence = null

func _init() -> void:
	pass

func _ready() -> void:
	# TODO: Audio and voices setup
	#for voice in self.current_dialog.get_voices():
	#	pass
	#for every voice in get_voices()
	#	instance audioplayer
	pass

func clear() -> void:
	# TODO: Clear changed things in player	
	pass

func set_dialog(dialog: MDSTypes.Dialog) -> void:
	# TODO: Load?
	pass

func play_dialog() -> void:
	# TODO: Start the show
	self.animations.play()
	_process_text()
		#symbols shown += 1
		#trigger audion on specified symbols
	#show proceed sprite (if any)
	#fire signal when finished
	
	pass

func _process_text() -> void:
	# TODO: Text process
	self.textwindow.visible_characters += 1
	if self.current_sentence.get_text()[self.textwindow.get_visible_characters() - 1] in audible_chars:
		#audioplayer.trigger
		pass
