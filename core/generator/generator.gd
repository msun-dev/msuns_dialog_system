class_name MDSGenerator

var mdsdata: MDSTypes.MDSData

# TODO: Success codes on methods

func _init() -> void:
	mdsdata = MDSTypes.MDSData.new()
	# TODO: Signals connection or other shit

#region CLASSES_GENERATION

func create_character(alias: String) -> MDSTypes.Character:
	var character: MDSTypes.Character = mdsdata.get_characters().create_character(alias)
	return character

func create_emotion(character: MDSTypes.Character) -> MDSTypes.Emotion:
	var emotion: MDSTypes.Emotion = character.create_emotion()
	return emotion
	
func create_dialog(alias: String = "New Dialog") -> MDSTypes.Dialog:
	var dialog: MDSTypes.Dialog = mdsdata.get_dialogs().create_dialog(alias)
	return dialog

func create_sentence(dialog: MDSTypes.Dialog) -> MDSTypes.Sentence:
	var sentence: MDSTypes.Sentence = dialog.create_sentence()
	return sentence

#endregion

#region CLASSES_UPDATES

func update_character() -> void:
	pass

func update_emotion(
	emotion: MDSTypes.Emotion, 
	alias: String, 
	voice: String, 
	speed: float, 
	image: String, 
	font: String) -> void:
	emotion.update(alias, voice, speed, image, font)

func update_sentence(sentence: MDSTypes.Sentence, char_alias: String, emotion: String, text: String) -> void:
	sentence.update(char_alias, emotion, text)

#endregion

#region MISC

func clear_data() -> void:
	mdsdata = MDSTypes.MDSData.new() 

func print_data() -> void:
	var mdsdata_string: String = JSON.stringify(mdsdata.to_dict(), "\t", false)
	print(mdsdata_string)

func save_data(initial_path: String = "", prettify: bool = false) -> String:
	# TODO: Check if file exists: true ->  append (n) thingy
	# TODO: Filepath check before append 
	var full_path: String = initial_path + mdsdata.get_filename()
	var file: FileAccess = FileAccess.open(full_path, FileAccess.WRITE)
	var string_mdsdata: String = JSON.stringify(mdsdata.to_dict(), "\t")
	file.store_string(String(string_mdsdata))
	return full_path

#endregion
