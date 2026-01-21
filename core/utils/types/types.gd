class_name MDSTypes

# TODO: ? Replace types with actual types. voice: (String > AudioStream) etc
# TODO: Make var names less ambiguous 
# TODO: Access methods. Check generator code where you access variables and replace them
# TODO: Add `self` for clarity

#region MDSData

class MDSData:
	var filename:	String
	var characters: Characters
	var dialogs:    Dialogs
	
	func _init() -> void:
		self.filename = "new_dialog_data"
		self.characters = Characters.new()
		self.dialogs = Dialogs.new()
	
	#region SETTERS
	
	func set_filename(name: String) -> void:
		self.filename = name
	
	#endregion 
	
	#region GETTERS
	
	func get_filename() -> String:
		return (self.filename + ".json")
		
	func get_characters() -> Characters:
		return self.characters
		
	func get_dialogs() -> Dialogs:
		return self.dialogs
	
	#endregion
	
	func to_dict() -> Dictionary:
		# TODO: to_dict > _to_String?
		var dict: Dictionary = {
			"filename"  : self.filename,
			"characters": self.characters.to_array(),
			"dialogs"   : self.dialogs.to_array()
		}
		return dict

	func print_data() -> void:
		print(JSON.stringify(self.to_dict(), "\t"))

#endregion

#region CHARACTERS

class Characters:
	var characters: Array[Character]

	func create_character(alias: String) -> Character:
		var character := Character.new(alias)
		self.characters.append(character)
		return character
	
	func get_character_by_alias(alias: String) -> Character:
		var i: int = 0
		for character in characters:
			if character.alias == alias:
				break
			i += 1
		return characters.get(i)
	
	func to_dict() -> Dictionary:
		var chars: Array[Dictionary]
		for c in characters:
			chars.append(c.to_dict())
		var dict: Dictionary = {
			"characters": chars
		}
		return dict

	func to_array() -> Array[Dictionary]:
		var character_dicts: Array[Dictionary]
		for character in characters:
			character_dicts.append(character.to_dict())
		return character_dicts

class Character:
	var alias   : String
	var emotions: Array[Emotion]

	
	func _init(a: String) -> void:
		alias    = a
		emotions = []
		
	func create_emotion() -> MDSTypes.Emotion:
		var emotion := MDSTypes.Emotion.new()
		emotions.append(emotion)
		return emotion

	func add_emotion(e: Emotion) -> void:
		emotions.append(e)
		
	func get_alias() -> String:
		return alias

	func to_dict() -> Dictionary:
		var ed: Array[Dictionary]
		for em in emotions:
			ed.append(em.to_dict())
		var dict: Dictionary = {
			"alias": alias,
			"emotions": ed
		}
		return dict
	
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
			   _font: String = "font_path") -> void:
		update(_alias, _voice, _speed, _image, _font)

	func update(_alias: String, _voice: String, _speed: float, _image: String, _font: String) -> void:
		alias = _alias
		voice = _voice
		speed = _speed
		image = _image
		font = _font

	func to_dict() -> Dictionary:
		var dict: Dictionary = {
			"alias": alias,
			"voice": voice,
			"speed": speed,
			"image": image,
			"font":  font
		}
		return dict

#endregion

#region DIALOGS

class Dialogs:
	var dialogs: Array[Dialog]
	
	func get_dialog_by_alias() -> Dialog:
		# TODO: Implement
		push_error("You should not use this method. Yet!")
		var dialog = MDSTypes.Dialog.new()
		return dialog
	
	func get_dailog_by_id() -> Dialog:
		# TODO: Implement
		push_error("You should not use this method. Yet!")
		var dialog = MDSTypes.Dialog.new()
		return dialog
	
	func get_available_id() -> int:
		var id: int = 0;
		return id
	
	func create_dialog(alias: String) -> Dialog:
		var dialog := Dialog.new(-1, alias)
		dialogs.append(dialog)
		return dialog
	
	func to_dict() -> Dictionary:
		var dialog_dicts: Array[Dictionary]
		for dialog in dialogs:
			dialog_dicts.append(dialog.to_dict())
		var dict: Dictionary = {
			"dialogs": dialog_dicts
		}
		return dict
	
	func to_array() -> Array[Dictionary]:
		var dialog_dicts: Array[Dictionary]
		for dialog in dialogs:
			dialog_dicts.append(dialog.to_dict())
		return dialog_dicts

class Dialog:
	var id		 : int
	var alias	 : String
	var sentences: Array[Sentence]
	
	func _init(_id: int = -1, _alias: String = "") -> void:
		id		  = _id
		alias	  = _alias
		sentences = []
	
	func create_sentence() -> Sentence:
		var sentence: Sentence = Sentence.new()
		sentences.append(sentence)
		return sentence
	
	func to_dict() -> Dictionary:
		var sentence_dicts: Array[Dictionary]
		for sentence in sentences:
			sentence_dicts.append(sentence.to_dict())
		var dict: Dictionary = {
			"alias": alias,
			"sentences": sentence_dicts
		}
		return dict

# TODO: int instead of char_alias	
# TODO: Override variables

class Sentence:
	var char_alias   : String
	var emotion_alias: String
	var text         : String

	func _init(_char_alias: String = "character alias", 
			   _emotion_alias: String = "emotion alias",
			   _text: String = "Hello, World!") -> void:
		update(_char_alias, _emotion_alias, _text)
		
	func update(_char_alias: String, _emotion_alias: String, _text: String) -> void:
		char_alias = _char_alias
		emotion_alias = _emotion_alias
		text = _text
	
	func to_dict() -> Dictionary:
		var dict: Dictionary = {
			"char_alias": char_alias,
			"emotion_alias": emotion_alias,
			"text": text
		}
		return dict

#endregion
