class_name MDSDialogPlayer extends CanvasLayer

@export var textwindow: RichTextLabel
@export var avatar: TextureRect
@export var cooldown: Timer
@export var animations: AnimationPlayer

@export_category("Audio trigger parameters")
@export var audible_chars: Array[String]

enum States {
	NULL,
	PLAYING,
	WAITING,
}

var state: States = self.States.NULL
var manager: MDSDialogManager
var manager_signalbus: MDSManagerSignalBus
var current_dialog: MDSTypes.Dialog = null
var current_sentence: MDSTypes.Sentence = null
var current_voice: Node = null

func _ready() -> void:
	self.hide()

func _process(delta: float) -> void:
	match self.state:
		self.States.NULL:
			pass
		self.States.PLAYING:
			_process_text()
		self.States.WAITING:
			# TODO: [c] Implement
			#show proceed sprite (if any)
			# TODO: [c] If last sentence
			#fire signal when finished
			pass
	
func _process_text() -> void:
	# TODO: Text process
	if (!self.cooldown.is_stopped()): 
		return
	self.textwindow.visible_characters += 1
	self.cooldown.start()
	if (self.textwindow.visible_characters == self.current_sentence.get_text().length()):
		self.state = self.States.WAITING
	if self.current_sentence.get_text()[self.textwindow.get_visible_characters() - 1] in audible_chars:
		#current_voice.trigger()
		pass

func set_dialog(dialog: MDSTypes.Dialog) -> void:
	current_dialog = dialog
	current_sentence = current_dialog.get_first_sentence()
	self.textwindow.set_text(self.current_sentence.get_text())
	self.textwindow.set_visible_characters(0)
	# TODO: Characters setup
	#self.set_character()
	#for voice in self.current_dialog.get_voices():
	pass
	#for every voice in get_voices()
	#	instance audioplayer	

func set_character() -> void:
	# TODO: [e] Own timer since in-built can be affected by engine time
	self.cooldown.set_wait_time(0.001)

func clear() -> void:
	pass

func play_dialog() -> void:
	self.set_character()
	self.show()
	self.animations.play("appear")
	await self.animations.animation_finished
	self.state = States.PLAYING

func stop_dialog() -> void:
	self.state == States.NULL
	await self.animations.play("disappear")
	self.hide()
