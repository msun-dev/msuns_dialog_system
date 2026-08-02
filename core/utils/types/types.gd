class_name MDSTypes

# TODO: [e] Bbcode support

class MDSData:
	var name      : String
	var base_path : String
	var characters: Array[Character]
	var dialogs   : Array[Dialog]
	# 
	var animate_player: bool
	var animate_text  : bool
	
	func _init() -> void:
		self.name       = ""
		self.base_path  = "" # for resources
		self.characters = []
		self.dialogs    = []
		self.animate_player = true
		self.animate_text   = true
	
	# Filename	
	func set_name(name: String) -> void:
		self.name = name
	
	func get_name() -> String:
		return self.name
	
	# Base path
	func set_base_path(base_path: String) -> void:
		self.base_path = base_path
	
	func get_path_to_resource(path: String) -> String:
		return self.base_path + ("/" if !self.base_path.ends_with("/") else "") + path
	
	# Characters	
	func get_character_by_id(id: int) -> Character:
		for character in self.characters:
			if (character.id == id):
				return character
		return null
	
	func get_character_by_alias(alias: String) -> Character:
		for character in self.characters:
			if (character.alias == alias):
				return character
		return null
	
	func get_characters() -> Array[Character]:
		return self.characters
	
	func get_voice_aliases() -> Array[StringName]:
		var voice_aliases: Array[StringName] = []
		for character in self.characters:
			voice_aliases.append(character.get_voices())
		return voice_aliases
	
	# Dialogs
	func get_dialogs() -> Array[Dialog]:
		return self.dialogs
	
	func get_dialog_by_id(id: int) -> Dialog:
		for dialog in self.dialogs:
			if (dialog.id == id):
				return dialog
		return null
		#var i: int = self.dialogs.find_custom(
			#(func(alias, dialog): return dialog if dialog.alias == alias else null).bind(alias)
		#)
		#return self.dialogs[i]
	
	# Utils
	func to_dict() -> Dictionary:
		var characters: Array[Dictionary] = []
		for character in self.characters: characters.append(character.to_dict())
		var dialogs: Array[Dictionary] = []
		for dialog in self.dialogs: dialogs.append(dialog.to_dict())
		var dictionary: Dictionary = {
			"name"      : self.name,
			"base_path" : self.base_path,
			"characters": characters,
			"dialogs"   : dialogs,
			"animate_player": self.animate_player,
			"animate_text"  : self.animate_text
		}
		return dictionary

	func print_data() -> void:
		print(JSON.stringify(self.to_dict(), "\t"))

class Character:
	var id      : int
	var alias   : String
	var emotions: Array[Emotion]
	
	func _init(
			id: int,
			alias: String = "",
		) -> void:
		self.id       = id
		self.emotions = []
		self.update(alias)
		
	func update(
			alias: String = self.alias,
		) -> void:
		self.alias = alias
	
	func get_emotion_by_id(id: int) -> Emotion:
		for emotion in self.emotions:
			if (emotion.id == id):
				return emotion
		return null
	
	func get_emotion_by_alias(alias: String) -> Emotion:
		for emotion in self.emotions:
			if (emotion.alias == alias):
				return emotion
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
	var id: int
	var alias: String
	var voice: String
	var speech_delay: float 
	var image: String
	var font : String
	
	var voice_data: AudioStream 
	var image_data: ImageTexture
	var  font_data: FontFile
	
	func _init(
			id: int,
			alias: String = "",
			voice: String = "",
			speech_delay: float = -0.1,
			image: String = "",
			font: String = ""
		) -> void:
		self.id = id
		update(alias, voice, speech_delay, image, font)

	func update(
			alias       : String = self.alias,
			voice       : String = self.voice,
			speech_delay: float  = self.speech_delay,
			image       : String = self.image,
			font        : String = self.font
		) -> void:
		self.alias = alias
		self.voice = voice
		self.speech_delay = speech_delay
		self.image = image
		self.font  = font

	func to_dict() -> Dictionary:
		var dictionary: Dictionary = {
			"id": self.id,
			"alias": self.alias,
			"voice": self.voice,
			"speech_delay": self.speech_delay,
			"image": self.image,
			"font" : self.font
		}
		return dictionary
		
class Dialog:
	var id		 : int
	var alias	 : String
	var sentences: Array[Sentence]
	
	func _init(
			id: int, 
			alias: String = "",
		) -> void:
		self.id		  = id
		self.alias	  = alias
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
	var character_id: int
	var emotion_id  : int
	var text        : String

	func _init(
			character_id: int = -1,
			emotion_id  : int = -1,
			text        : String = ""
		) -> void:
		update(character_id, emotion_id, text)
	
	func update(
			character_id: int    = self.character_id,
			emotion_id  : int    = self.emotion_id,
			text        : String = self.text
		) -> void:
		self.character_id = character_id
		self.emotion_id   = emotion_id
		self.text         = text
	
	func get_text() -> String:
		return text
	
	func to_dict() -> Dictionary:
		var dictionary: Dictionary = {
			"character_id": self.character_id,
			"emotion_id"  : self.emotion_id,
			"text"        : self.text
		}
		return dictionary
