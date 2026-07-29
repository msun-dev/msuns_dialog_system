class_name MDSGenerator

# TODO: [c] Move methods that work with multiple classes here

var mdsdata: MDSTypes.MDSData

const new_data_name  : StringName = "New Dialog Data"
const new_data_ext   : String = ".json"
const new_dialog_name: String = "New Dialog"

func _init() -> void:
	mdsdata = MDSTypes.MDSData.new()
	mdsdata.set_name(new_data_name)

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

# Characters
func create_character(alias: String, id: int = -1) -> MDSTypes.Character:
	# TODO: [t] Test
	if (mdsdata.get_character_by_alias(alias)):
		printerr("Character with this alias exists! Choose another!")
		return null
	if (id != -1 && mdsdata.get_character_by_id(id)):
		printerr("Character with this id exists! Choose another!")
		return null
	else:
		id = 0
		for c in self.mdsdata.characters:
			if (c.id == id):
				id += 1
		
	var character := MDSTypes.Character.new(alias, id)
	self.mdsdata.characters.append(character)
	return character

func create_character_empty() -> MDSTypes.Character:
	return self.create_character("")

func update_character(character: MDSTypes.Character, alias: String) -> void:
	character.update(alias)

# Emotions
func create_emotion(
			character: MDSTypes.Character,
			alias: String,
			voice: String,
			speed: float,
			image: String,
			font : String
		) -> MDSTypes.Emotion:
		if (character.get_emotion(alias) != null):
			push_error("Emotion with this alias already exists! Choose another!")
			return null
		var emotion := MDSTypes.Emotion.new(alias, voice, speed, image, font)
		character.emotions.append(emotion)
		return emotion

func create_emotion_empty(character: MDSTypes.Character) -> MDSTypes.Emotion:
	return self.create_emotion(character, "", "", 0, "", "")

func update_emotion(
		emotion: MDSTypes.Emotion, 
		alias: String, 
		voice: String, 
		speed: float, 
		image: String, 
		font : String
	) -> void:
	# TODO: [eb] Check if alias already exists or else bug!
	emotion.update(alias, voice, speed, image, font)

# Dialogs
func create_dialog(alias: String, id: int = -1) -> MDSTypes.Dialog:
	if (id == -1):
		id = 0
		for d in self.mdsdata.dialogs:
			if (d.id == id):
				id += 1
			else:
				break
	else:
		for d in self.mdsdata.dialogs:
			if (d.id == id):
				push_error("Dialog with this id already exists!")
				return
	var dialog := MDSTypes.Dialog.new(id, alias)
	self.mdsdata.dialogs.append(dialog)
	return dialog

# Sentences
func create_sentence(
		dialog: MDSTypes.Dialog,
		char_alias: String, emotion_alias: String, text: String
	) -> MDSTypes.Sentence:
	# TODO: [eb] Search if char_alias exists/emot_al exist or else it can break!
	var sentence := MDSTypes.Sentence.new(char_alias, emotion_alias, text)
	dialog.sentences.append(sentence)
	return sentence

func create_sentence_empty(dialog: MDSTypes.Dialog) -> MDSTypes.Sentence:
	return self.create_sentence(dialog, "", "", "")

func update_sentence(
		sentence: MDSTypes.Sentence,
		char_alias: String,
		emotion: String,
		text: String
		) -> void:
	
	sentence.update(char_alias, emotion, text)
