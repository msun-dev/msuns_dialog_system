class_name MDSTypes

# TODO: [c] Add MDSAudioPlayer to Character

# TODO: [ce] Add ability to not animate text
# TODO: [?be] Replace types with actual types. voice: (String > AudioStream) etc
# TODO: [e] Bbcode support
# TODO: [be] Remove "Characters" and "Dialogs" classes and move methods to MDSData
# TODO: [be] Renames: character -> entity, emotion -> variation

#region MDSData


const data_dictionary: Dictionary = \
# DO NOT USE.
{
		"filename": "new_mds_data.json",
		"characters":
			[
				{
					"character_alias": "new_character",
					"emotions":
						[
							{
								"emotion_alias": "new_emotion",
								"voice": "voice_filepath",
								"speed": 0.1,
								"image": "image_filepath",
								"font": "font_filepath"
							}
						]
				}
			],
		"dialogs":
			[
				{
					"dialog_alias": "new_dialog",
					"sentences":
						[
							{
								"character_alias": "character_alias",
								"character_emotion": "character_emotion",
								"text": "",
							}
						]
				}
			]
}

class MDSData:
	var filename  : String
	var characters: Characters
	var dialogs   : Dialogs
	
	func _init() -> void:
		self.filename   = "new_dialog_data"
		self.characters = Characters.new()
		self.dialogs    = Dialogs.new()
	
	func set_filename(name: String) -> void:
		self.filename = name
	
	func get_filename() -> String:
		return (self.filename + ".json")
		
	func get_characters() -> Characters:
		return self.characters
		
	func get_dialogs() -> Dialogs:
		return self.dialogs
	
	func get_dialog(id: int) -> Dialog:
		return self.dialogs.get_dialog_by_id(id)
	
	func get_voices() -> Array:
		return self.characters.get_voices()
		
	func to_dict() -> Dictionary:
		var dict: Dictionary = {
			"filename"  : self.filename,
			"characters": self.characters.to_array(),
			"dialogs"   : self.dialogs.to_array()
		}
		return dict

	func print_data() -> void:
		print(JSON.stringify(self.to_dict(), "\t"))


class Characters:
	var characters: Array[Character]

	func _init() -> void:
		self.characters = []

	func create_character(alias: String) -> Character:
		var character := Character.new(alias)
		character.set_alias(alias)
		self.characters.append(character)
		return character
	
	func get_character_by_alias(alias: String) -> Character:
		var i: int = 0
		for character in self.characters:
			if character.alias == alias:
				break
			i += 1
		var char: Character = self.characters[i]
		return char
	
	func get_voices() -> Array:
		var voices: Array = []
		for character in self.characters:
			voices.append(character.get_voices())
		return voices
	
	func to_dict() -> Dictionary:
		var character_array: Array[Dictionary]
		for character in self.characters:
			character_array.append(character.to_dict())
		var dictionary: Dictionary = {
			"characters": character_array
		}
		return dictionary

	func to_array() -> Array[Dictionary]:
		var character_array: Array[Dictionary]
		for character in self.characters:
			character_array.append(character.to_dict())
		return character_array

class Character:
	var alias   : String
	var emotions: Array[Emotion]
	
	func _init(a: String) -> void:
		self.alias    = ""
		self.emotions = []
		
	func create_emotion() -> MDSTypes.Emotion:
		var emotion := MDSTypes.Emotion.new()
		self.emotions.append(emotion)
		return emotion

	func add_emotion(e: Emotion) -> void:
		self.emotions.append(e)
	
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
			"alias"   : self.alias,
			"emotions": emotion_array
		}
		return dictionary
	
class Emotion:
	var alias: String
	var voice: String
	var speed: float
	var image: String
	var font : String
	
	func _init(_alias: String = "New Emotion",
			   _voice: String = "voice_path",
			   _speed: float = 0.5,
			   _image: String = "image_path",
			   _font : String = "font_path") -> void:
		update(_alias, _voice, _speed, _image, _font)

	func get_voice() -> String:
		return self.voice

	func update(_alias: String, _voice: String, _speed: float, _image: String, _font: String) -> void:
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


class Dialogs:
	var dialogs: Array[Dialog]
	
	func _init() -> void:
		self.dialogs = []
	
	func get_dialog_by_alias() -> Dialog:
		# TODO: [c] Implement
		push_error("You should not use this method. Yet!")
		var dialog := MDSTypes.Dialog.new()
		return dialog
	
	func get_dialog_by_id(id: int) -> Dialog:
		return self.dialogs.get(id)
	
	func get_available_ids() -> Array[int]:
		var ids: Array[int] = []
		for d in dialogs:
			ids.append(d.get_id())
		return ids
	
	func create_dialog(id: int, alias: String) -> Dialog:
		var dialog := Dialog.new(id, alias)
		self.dialogs.append(dialog)
		return dialog
	
	func to_dict() -> Dictionary:
		var dialog_array: Array[Dictionary]
		for dialog in self.dialogs:
			dialog_array.append(dialog.to_dict())
		var dictionary: Dictionary = {
			"dialogs": dialog_array
		}
		return dictionary
	
	func to_array() -> Array[Dictionary]:
		var dialog_array: Array[Dictionary]
		for dialog in self.dialogs:
			dialog_array.append(dialog.to_dict())
		return dialog_array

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
	
	func get_first_sentence() -> MDSTypes.Sentence:
		return self.sentences[0]
	
	func to_dict() -> Dictionary:
		var sentence_array: Array[Dictionary]
		for sentence in self.sentences:
			sentence_array.append(sentence.to_dict())
		var dictionary: Dictionary = {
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
			   _text: String = "Hello, World!") -> void:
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
