class_name MDSTypes

# TODO: [e] Bbcode support
# TODO: [be] Remove "Characters" and "Dialogs" classes and move methods to MDSData
# TODO: [be] Renames: character -> entity, emotion -> variation

class MDSData:
	var   name      : String
	var   characters: Array[Character]
	var   dialogs   : Array[Dialog]
	
	func _init() -> void:
		self.name       = ""
		self.characters = []
		self.dialogs    = []
	
	# Filename	
	func set_name(name: String) -> void:
		self.name = name
	
	func get_name() -> String:
		return self.name
	
	
	# Characters	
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
		var cas: Array[StringName] = []
		for s in d.sentences:
			var ca: String = s.char_alias 
			if (ca not in cas):
				cas.append(s)
		for a in cas:
			c.append(self.get)
		return c
	
	func get_voice_aliases() -> Array[StringName]:
		var voice_aliases: Array[StringName] = []
		for character in self.characters:
			voice_aliases.append(character.get_voices())
		return voice_aliases
	
	
	# Dialogs
	func get_dialogs() -> Array[Dialog]:
		return self.dialogs
	
	func get_dialog_by_id(id: int) -> Dialog:
		for d in self.dialogs:
			if (d.id == id):
				return d
		return null
	
	func get_dialog_by_alias(alias: String) -> Dialog:
		for d in self.dialogs:
			if (d.alias == alias):
				return d
		return null
		#
		#var i: int = self.dialogs.find_custom(
			#(func(alias, dialog): return dialog if dialog.alias == alias else null).bind(alias)
		#)
		#return self.dialogs[i]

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
			"name"      : self.name,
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
	
	func _init(a: String = "", id: int = -1) -> void:
		self.id       = id;
		self.alias    = a
		self.emotions = []
	
	func update(alias: String) -> void:
		self.alias = alias
	
	func get_emotion(alias: String) -> Emotion:
		for e in self.emotions:
			if (e.alias == alias):
				return e
		return null
	
	func get_voices() -> Array[StringName]:
		var voices: Array[StringName]
		for emotion in self.emotions:
			var voice: String = emotion.get_voice()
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
	
	func _init(
			alias: String = "New Emotion",
			voice: String = "voice_path",
			speed: float = 0.25,
			image: String = "image_path",
			font : String = "font_path"
		) -> void:
		update(alias, voice, speed, image, font)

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
	
	func get_character_aliases() -> Array[StringName]:
		var ca: Array[StringName] = []
		for s in self.sentences:
			ca.append(s.char_alias)
		return ca
	
	func get_size() -> int:
		return self.sentences.size()
	
	func get_sentence(id: int) -> Sentence:
		return self.sentences.get(id)
	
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
