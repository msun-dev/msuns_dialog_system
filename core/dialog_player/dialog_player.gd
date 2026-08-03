class_name MDSDialogPlayer extends CanvasLayer

# TODO: [c] Show/hide proceed on waiting state
# TODO: [c] Skip sentence animation + spam protection
# TODO: [e] Optimization in loaded character: duplicates

@export var container: SubViewportContainer
@export var background: TextureRect
@export var proceed_texture: TextureRect
@export var animations: AnimationPlayer

@export var textwindow: RichTextLabel
@export var avatar: TextureRect
@export var cooldown: Timer
@export var audio_player: AudioStreamPlayer

@export_category("Playing Parameters")
@export var proceed_actions: Array[StringName]
@export var audible_chars: StringName

enum States {
	READY,   # nothing is happening. (before and after playing dialog)
	PLAYING, # playing sentence
	WAITING, # waiting for the input
	PAUSED,  # paused by managers
	ERROR,   # Something went wrong
}

var manager: MDSDialogManager
var manager_signalbus: MDSManagerSignalBus
var state: States = self.States.READY

var mds_data: MDSTypes.MDSData = null
var cur_dialog: MDSTypes.Dialog = null
var cur_dialog_id: int = -1
var cur_sentence: MDSTypes.Sentence = null
var cur_sentence_index: int = -1
var cur_char_id   : int = -1
var cur_emotion_id: int = -1

var animate_player: bool = true
var animate_text: bool = true


func _ready() -> void:
	if (self.background.get_texture().is_class("PlaceholderTexture2D")):
		self.background.set_texture(null)
	if (self.proceed_texture.get_texture().is_class("PlaceholderTexture2D")):
		self.proceed_texture.set_texture(null)
	if (self.avatar.get_texture().is_class("PlaceholderTexture2D")):
		self.avatar.set_texture(null)
	self.container.set_modulate(Color(1, 1, 1, 0.0))
	self.proceed_texture.set_modulate(Color(1, 1, 1, 0.0))
	self.hide()
	
func _input(event: InputEvent) -> void:
	if (self.state != States.WAITING):
		return
	# TODO: [?????] Refractor
	
	for a in proceed_actions:
		if (Input.is_action_just_pressed(a, false)):
			self.proceed_texture.set_modulate(Color(1, 1, 1, 0.0))
			self.set_next_sentence()

func _process(delta: float) -> void:
	match self.state:
		self.States.READY:
			pass
		self.States.PLAYING:
			_process_text()	
		self.States.PAUSED:
			pass


func _process_text() -> void:
	if (!self.animate_text):
		self.textwindow.set_visible_ratio(1)
		_sentence_shown_proc()
		return
	if (!self.cooldown.is_stopped()): 
		return
	self.textwindow.visible_characters += 1
	self.cooldown.start()
	if (self.textwindow.visible_characters == self.cur_sentence.get_text().length()):
		_sentence_shown_proc()
	if self.audible_chars.is_empty():
		audio_player.play()
	else:
		if self.cur_sentence.get_text()[
				self.textwindow.get_visible_characters() - 1
			].to_lower() in audible_chars:
			audio_player.play()

func _sentence_shown_proc() -> void:
	self.proceed_texture.set_modulate(Color(1, 1, 1, 1.0))
	self.state = self.States.WAITING
	manager_signalbus.sentence_shown.emit(self.cur_sentence_index)

func _load_characters() -> void:
	for character in mds_data.characters:
		for emotion in character.emotions:
			# Avatar
			var image: Image = Image.load_from_file(
				mds_data.get_path_to_resource(emotion.image)
			)
			if (!image):
				push_error(
					"Couldn't load avatar image for emotion ", emotion.alias,
					", character ", character.alias,
					"! Setting empty value"
				)
				emotion.image_data = null
			
			var image_texture: ImageTexture = ImageTexture.create_from_image(image)
			if (!image_texture):
				push_error(
					"Couldn't create ImageText for emotion ", emotion.alias,
					", character ", character.alias,
					"!"
				)
				image_texture = null
			emotion.image_data = image_texture
			# Voice
			var voice: AudioStream = null
			var sample_path = mds_data.get_path_to_resource(emotion.voice)
			match sample_path.get_extension():
				"wav":
					voice = AudioStreamWAV.load_from_file(sample_path)
				"mp3":
					voice = AudioStreamMP3.load_from_file(sample_path)
				"ogg":
					voice = AudioStreamOggVorbis.load_from_file(sample_path)
				_:
					printerr("No way this extension is here! (%s)" % [sample_path])
				#stream = load(sample_path)
			emotion.voice_data = voice
			# Font
			var font: FontFile = null
			font = load(mds_data.get_path_to_resource(emotion.font))
			if (!font):
				push_error(
					"Couldn't load font file for character ", character.alias,
					", emotion ", emotion.alias, "!"
				)
			emotion.font_data = font
		# for e in c.emotions
	# for c in cs

func _change_character(sentence: MDSTypes.Sentence) -> void:
	if (cur_char_id != cur_sentence.character_id):
		manager_signalbus.emotion_changed.emit(cur_sentence.character_id)
	cur_char_id = cur_sentence.character_id
	var cur_char: MDSTypes.Character = mds_data.get_character_by_id(cur_char_id)
	if (cur_emotion_id != cur_sentence.emotion_id):
		manager_signalbus.emotion_changed.emit(cur_char_id, cur_sentence.emotion_id)
	cur_emotion_id = cur_sentence.emotion_id
	var cur_emotion: MDSTypes.Emotion = cur_char.get_emotion_by_id(cur_emotion_id)
	
	# TODO: [?g] Ifs
	if (cur_emotion.image_data):
		self.avatar.set_texture(cur_emotion.image_data if not null else null)
	if (cur_emotion.font_data):
		# NB: I highly dislike how it is done in godot. Why can't I change font used in text
		# using its own method instead of this shit I used below?
		self.textwindow.add_theme_font_override("normal_font", cur_emotion.font_data)
	self.textwindow.set_text(self.cur_sentence.get_text())
	self.textwindow.set_visible_characters(0)
	if (cur_emotion.voice_data):
		self.audio_player.set_stream(cur_emotion.voice_data)
	self.cooldown.set_wait_time(cur_emotion.speech_delay)

func load_mds_data(data: MDSTypes.MDSData) -> void:
	self.mds_data = data
	self.animate_player = self.mds_data.animate_player
	self.animate_text = self.mds_data.animate_text
	self._load_characters()

func set_sentence(sentence_index: int) -> void:
	var next_sentence: MDSTypes.Sentence = cur_dialog.sentences.get(cur_sentence_index)
	if (!next_sentence):
		self.stop_dialog()
		self.state = self.States.READY
		return
	
	self.cur_sentence = next_sentence
	self._change_character(self.cur_sentence)

	self.state = self.States.PLAYING
	manager_signalbus.sentence_new.emit(self.cur_sentence_index)

func set_next_sentence() -> void:
	self.cur_sentence_index += 1
	self.set_sentence(self.cur_sentence_index)

# Flow controls
func clear() -> void: # TODO: [e]
	pass
	
func set_dialog_by_id(id: int) -> void: # TODO: [b] Error checks
	var d: MDSTypes.Dialog = mds_data.get_dialog_by_id(id)
	if (d):
		cur_dialog_id = d.id
		cur_dialog = d
		cur_sentence_index = 0
		set_sentence(cur_sentence_index)
		
func play_dialog() -> void:
	manager_signalbus.dialog_started.emit(self.cur_dialog_id)
	self.show()
	if (!self.animate_player):
		self.container.set_modulate(Color.WHITE)
		return
	self.container.set_visible(true)
	self.animations.play("appear")
	await self.animations.animation_finished
	self.state = States.PLAYING
	manager_signalbus.sentence_new.emit(self.cur_sentence_index)

func stop_dialog() -> void:
	manager_signalbus.dialog_ended.emit(self.cur_dialog_id)
	self.state == States.READY
	if (!self.animate_player):
		self.hide()
		return
	self.animations.play("disappear")
	await self.animations.animation_finished
	self.hide()
