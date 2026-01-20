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
	
	func set_filename(name: String) -> void:
		self.filename = name
		
	func get_filename() -> String:
		return (self.filename + ".json")
		
	func get_characters() -> Characters:
		return self.characters
	
	func get_character(character_alias: String) -> Character:
		return self.characters.get_character_by_alias(character_alias)
	
	func to_dict() -> Dictionary:
		var dict: Dictionary = {
			"filename": filename,
			"characters": characters.to_array(),
			"dialogs":    dialogs.to_array()
		}
		return dict

#endregion

#region CHARACTERS

class Characters:
	var characters: Array[Character]

	func add_character(c: Character) -> void:
		characters.append(c)
	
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
	
	func _init(a: String, s: float, f: String, v: String = "", i: String = "") -> void:
		alias = a
		voice = v
		speed = s
		image = i
		font  = f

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
	
	func add_dialog(dialog: Dialog) -> void:
		dialogs.append(dialog)
	
	func get_latest_id() -> int:
		# TODO: Fix
		return dialogs.size()
	
	func get_dialog_by_id() -> void:
		# TODO: Implement
		pass
	
	func get_dialog_by_alias() -> void:
		# TODO: Implement
		pass
	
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
	var id       : int
	var alias	 : String
	var sentences: Array[Sentence]
	
	func _init(_id: int, _alias: String = "") -> void:
		id		  = _id
		alias	  = _alias
		sentences = []
	
	func add_sentence(sentence: Sentence) -> void:
		sentences.append(sentence)
	
	func to_dict() -> Dictionary:
		var sentence_dicts: Array[Dictionary]
		for sentence in sentences:
			sentence_dicts.append(sentence.to_dict())
		var dict: Dictionary = {
			"id": id,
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

	func _init(a: String, t: String) -> void:
		char_alias = a
		text	   = t
		
	func to_dict() -> Dictionary:
		var dict: Dictionary = {
			"char_alias": char_alias,
			"text": text
		}
		return dict

#endregion
