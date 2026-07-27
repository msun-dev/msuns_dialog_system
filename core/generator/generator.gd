class_name MDSGenerator

# TODO: ? Success codes on methods

var mdsdata: MDSTypes.MDSData

const default_dialog_name: String = "New Dialog"
const default_extension  : String = ".json"

func _init() -> void:
	mdsdata = MDSTypes.MDSData.new()

#region CLASSES_GENERATION

func create_character(id: int, alias: String) -> MDSTypes.Character:
	# TODO: [ce] Check if exists
	return mdsdata.create_character(id, alias) as MDSTypes.Character

func create_emotion(character: MDSTypes.Character) -> MDSTypes.Emotion:
	# TODO: [ce] Direct creation instead of character class
	# TODO: [ce] Check if exists
	return character.create_emotion() as MDSTypes.Emotion
	
func create_dialog(id: int, alias: String) -> MDSTypes.Dialog:
	# TODO: [ce] Check if id/alias exists
	return mdsdata.create_dialog(id, alias) as MDSTypes.Dialog

func create_sentence(dialog: MDSTypes.Dialog) -> MDSTypes.Sentence: 
	# TODO: [ce] Direct creation instead of character class
	# TODO: [ce] Check if exists
	return dialog.create_sentence() as MDSTypes.Sentence

#endregion

#region CLASSES_UPDATES

func update_character() -> void: # TODO: [c] Implement
	pass

func update_emotion(
		emotion: MDSTypes.Emotion, 
		alias: String, 
		voice: String, 
		speed: float, 
		image: String, 
		font : String
	) -> void:
	
	emotion.update(alias, voice, speed, image, font)

func update_sentence(
		sentence: MDSTypes.Sentence,
		char_alias: String,
		emotion: String,
		text: String
	) -> void:
	# TODO: [?] Character check
	
	sentence.update(char_alias, emotion, text)

#endregion

#region MISC

func clear_data() -> void:
	mdsdata = MDSTypes.MDSData.new() 

func print_data() -> void:
	var mdsdata_string: String = JSON.stringify(mdsdata.to_dict(), "\t", false)
	print(mdsdata_string)

func save_data(path: String = "", name: String = "new_dialog.json", prettify: bool = true) -> void:
	if !path.ends_with("/"): path+="/"
	var fullpath: String = path+name;
	var file: FileAccess = FileAccess.open(fullpath, FileAccess.WRITE)
	var string_mdsdata: String = JSON.stringify(mdsdata.to_dict(), "\t" if prettify else "", false, false)
	file.store_string(string_mdsdata)

#endregion
