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
	print("Saved file at: ", path, " as ", name)

# MDSData
func set_name(name: String) -> void:
	mdsdata.set_name(name)

func set_base_path(path: String) -> void:
	mdsdata.set_base_path(path)

func set_appear_animation(val: bool) -> void:
	mdsdata.animate_player = val

func set_text_animation(val: bool) -> void:
	mdsdata.animate_text = val

func toggle_appear() -> void:
	mdsdata.aniamte_player = !mdsdata.aniamte_player

func toggle_text() -> void:
	mdsdata.animate_text = !mdsdata.animate_text

# Characters
func create_character(
		alias: String = "New Character", id: int = -1
	) -> MDSTypes.Character:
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
		
	var character := MDSTypes.Character.new(id, alias)
	self.mdsdata.characters.append(character)
	return character

func update_character(character: MDSTypes.Character, alias: String) -> void:
	character.update(alias)

# Emotions
func create_emotion(
			character: MDSTypes.Character,
			alias: String = "New Emotion",
			voice: String = "voice path",
			speed: float = 0.1,
			image: String = "image path",
			font : String = "font path"
		) -> MDSTypes.Emotion:
		var id := 0
		for emotion in character.emotions:
			if (emotion.id == id):
				id = emotion.id + 1
		var emotion := MDSTypes.Emotion.new(id, alias, voice, speed, image, font)
		character.emotions.append(emotion)
		return emotion

func update_emotion(
		emotion: MDSTypes.Emotion, 
		alias: String = emotion.alias,
		voice: String = emotion.voice, 
		speech_delay: float = emotion.speech_delay, 
		image: String = emotion.image, 
		font : String = emotion.font
	) -> void:
	emotion.update(alias, voice, speech_delay, image, font)

# Dialogs
func create_dialog(
		alias: String = "New Dialog",
		id   : int    = -1,
	) -> MDSTypes.Dialog:
	if (id == -1):
		id = 0
		for dialog in self.mdsdata.dialogs:
			if (dialog.id == id):
				id += 1
	var new_dialog := MDSTypes.Dialog.new(id, alias)
	self.mdsdata.dialogs.append(new_dialog)
	return new_dialog

# Sentences
func create_sentence(
		dialog: MDSTypes.Dialog,
		character_id: int = 0, emotion_id: int = 0, text: String = "Hello, World!"
	) -> MDSTypes.Sentence:
	var sentence := MDSTypes.Sentence.new(character_id, emotion_id, text)
	dialog.sentences.append(sentence)
	return sentence

func update_sentence(
		sentence: MDSTypes.Sentence,
		character_id: int,
		emotion_id  : int,
		text        : String
		) -> void:
	
	sentence.update(character_id, emotion_id, text)
