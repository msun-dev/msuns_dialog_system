class_name MDSTypes

# TODO: [c] Add MDSAudioPlayer to Character

# TODO: [ce] Add ability to not animate text
# TODO: [e] Bbcode support
# TODO: [be] Remove "Characters" and "Dialogs" classes and move methods to MDSData
# TODO: [be] Renames: character -> entity, emotion -> variation

class MDSData:
	var   filename  : String
	const extension : StringName = ".json"
	var   characters: Array[Character]
	var   dialogs   : Array[Dialog]
	
	func _init() -> void:
		self.filename   = "new_dialog_data"
		self.characters = []
		self.dialogs    = []
	
	
	# Filename	
	func set_filename(name: String) -> void:
		self.filename = name
	
	func get_filename() -> String:
		return self.filename
		
	func get_filename_full() -> String:
		return (self.filename + ".json")
	
	
	# Characters
	func create_character(id: int, alias: String) -> Character:
		var character := Character.new(id, alias)
		self.characters.append(character)
		return character
	
	func get_character_by_id(id: int) -> Character: # TODO: [t]
		for c in self.characters:
			if (c.id == id):
				return c
		return null
	
	func get_character_by_alias(alias: String) -> Character: # TODO: [t]
		for character in self.characters:
			if (character.alias == alias):
				return character
		return null
	
	func get_characters() -> Array[Character]:
		return self.characters
	
	func get_characters_in_dialog(id: int) -> Array[Character]: # TODO: [t]
		var c: Array[Character] = []
		var d: Dialog = self.get_dialog_by_id(id)
		var cas: Array[String] = []
		for s in d.sentences:
			var ca: String = s.char_alias 
			if (ca not in cas):
				cas.append(s)
		for a in cas:
			c.append(self.get)
		return c
	
	func get_voices() -> Array: # TODO: [c] Redo the voices thing
		var voices: Array = []
		for character in self.characters:
			voices.append(character.get_voices())
		return voices
	
	
	# Dialogs
	func create_dialog(id: int, alias: String) -> Dialog:
		var dialog := Dialog.new(id, alias)
		self.dialogs.append(dialog)
		return dialog
	
	func get_dialogs() -> Array[Dialog]:
		return self.dialogs
	
	func get_dialog_by_id(id: int) -> Dialog: # TODO: [c]
		return Dialog.new()
	
	func get_dialog_by_alias(alias: String) -> Dialog: # TODO: [c]
		return Dialog.new()
		
	func get_available_dialog_ids() -> Array[int]: # TODO: [t]
		var ids: Array[int] = []
		for d in dialogs:
			ids.append(d.get_id())
		return ids
	
	# Utils
	func to_dict() -> Dictionary:
		var cs: Array[Dictionary] = []
		for c in self.characters: cs.append(c.to_dict())
		var ds: Array[Dictionary] = []
		for d in self.dialogs: ds.append(d.to_dict())
		var dict: Dictionary = {
			"filename"  : self.filename,
			"characters": cs,
			"dialogs"   : ds
		}
		return dict

	func print_data() -> void:
		print(JSON.stringify(self.to_dict(), "\t"))


class Character:
	var id      : int
	var alias   : String
	var emotions: Array[Emotion]
	
	func _init(id: int = -1, a: String = "") -> void:
		self.id       = id;
		self.alias    = a
		self.emotions = []
		
	func create_emotion() -> Emotion: # TODO: [c] Parameters
		var emotion := Emotion.new()
		self.emotions.append(emotion)
		return emotion
	
	func set_alias(alias: String) -> void:
		self.alias = alias
	
	func get_alias() -> String:
		return self.alias
		
	func get_voices() -> Array[String]:
		var voices: Array[String]
		for emotion in self.emotions:
			var voice: String = emotion.get_voice()
			# NB: Do we really need to check that?
			if voice != "":
				voices.append(voice)
		return voices

	func to_dict() -> Dictionary:
		var emotion_array: Array[Dictionary]
		for emotion in self.emotions:
			emotion_array.append(emotion.to_dict())
		var dictionary: Dictionary = {
			"id"      : self.id,
			"alias"   : self.alias,
			"emotions": emotion_array
		}
		return dictionary
	
class Emotion:
	var alias: String
	var voice: String # path
	var speed: float 
	var image: String # path
	var font : String # path
	
	func _init(_alias: String = "New Emotion",
			   _voice: String = "voice_path",
			   _speed: float = 0.5,
			   _image: String = "image_path",
			   _font : String = "font_path"
			) -> void:
		update(_alias, _voice, _speed, _image, _font)

	func get_voice() -> String:
		return self.voice

	func update(_alias: String,
				_voice: String,
				_speed: float,
				_image: String,
				_font: String
			) -> void:
		self.alias = _alias
		self.voice = _voice
		self.speed = _speed
		self.image = _image
		self.font  = _font

	func to_dict() -> Dictionary:
		var dict: Dictionary = {
			"alias": self.alias,
			"voice": self.voice,
			"speed": self.speed,
			"image": self.image,
			"font" : self.font
		}
		return dict
		

class Dialog:
	var id		 : int
	var alias	 : String
	var sentences: Array[Sentence]
	
	func _init(_id: int = -1, _alias: String = "") -> void:
		self.id		  = _id
		self.alias	  = _alias
		self.sentences = []
	
	func create_sentence() -> Sentence:
		var sentence: Sentence = Sentence.new()
		self.sentences.append(sentence)
		return sentence
	
	func get_id() -> int:
		return id
	
	func get_emotions() -> Array[Emotion]:
		var emotions: Array[Emotion] = []
		
		return emotions
	
	func get_voices() -> void:
		var voices: Array[String] = []
		
		for e in self.get_emotions():
			e.get_voice()
	
	func get_character() -> void:
		# TODO: [c] Implement
		pass
	
	func get_first_sentence() -> Sentence:
		return self.sentences[0]
	
	func to_dict() -> Dictionary:
		var sentence_array: Array[Dictionary]
		for sentence in self.sentences:
			sentence_array.append(sentence.to_dict())
		var dictionary: Dictionary = {
			"id"       : self.id,
			"alias"    : self.alias,
			"sentences": sentence_array
		}
		return dictionary


class Sentence:
	var char_alias   : String
	var emotion_alias: String
	var text         : String

	func _init(_char_alias: String = "character alias", 
			   _emotion_alias: String = "emotion alias",
			   _text: String = "Hello, World!"
			) -> void:
		update(_char_alias, _emotion_alias, _text)
	
	func get_text() -> String:
		return self.text
		
	func get_char_alias() -> String:
		return self.char_alias
		
	func update(_char_alias: String, _emotion_alias: String, _text: String) -> void:
		self.char_alias    = _char_alias
		self.emotion_alias = _emotion_alias
		self.text          = _text
	
	func to_dict() -> Dictionary:
		var dict: Dictionary = {
			"char_alias"   : self.char_alias,
			"emotion_alias": self.emotion_alias,
			"text"         : self.text
		}
		return dict
