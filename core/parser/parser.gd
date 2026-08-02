class_name MDSParser

var generator: MDSGenerator = MDSGenerator.new()

func _init() -> void:
	pass

func _read_file(filepath: String) -> String:
	var file: FileAccess = FileAccess.open(filepath, 1)
	var string_data: String = file.get_as_text()
	return string_data

func get_data(from: Dictionary, key: String, default: Variant) -> Variant:
	var data = from.get(key, default)
	if (data == default):
		push_error("Got default value. Something may be wrong!")
		print("Error: key: ", key, ", data: ", data)
	return data

func parse_data(filepath: String) -> MDSTypes.MDSData:
	var data_string: String = self._read_file(filepath)
	if (data_string == ""):
		push_warning("MDSParser._read_file: returned an empty string!")
		return MDSTypes.MDSData.new()
	
	assert(JSON.parse_string(data_string) != {}, "Huh?") # TODO: [c] What the fuck is this assert?
	
	var data_dict: Dictionary = JSON.parse_string(data_string)
	if (data_dict == {}):
		push_warning("MDSParser: Got an empty dictionary after parsing the string!")
		return MDSTypes.MDSData.new()
	
	# Data
	generator.set_name(get_data(data_dict, "name", ""))
	generator.set_base_path(get_data(data_dict, "base_path", ""))
	generator.set_appear_animation(get_data(data_dict, "animate_player", true))
	generator.set_text_animation(get_data(data_dict, "animate_text", true))
	
	# Characters
	var characters: Array = get_data(data_dict, "characters", [])
	for character in characters:
		var char_data: MDSTypes.Character = generator.create_character(
			get_data(character, "alias", ""),
			int(get_data(character, "id", -1))
		)
		var emotions: Array = get_data(character, "emotions", [])
		for emotion in emotions:
			var emotion_data: MDSTypes.Emotion = generator.create_emotion(
				char_data,
				get_data(emotion, "alias", ""),
				get_data(emotion, "voice", ""),
				get_data(emotion, "speech_delay", 0.0),
				get_data(emotion, "image", ""),
				get_data(emotion, "font", "")
			)
		#for emotion
	#for character
	
	# Dialogs
	var dialogs: Array = get_data(data_dict, "dialogs", [])
	for dialog in dialogs:
		var dialog_data: MDSTypes.Dialog = generator.create_dialog(
			get_data(dialog, "alias", ""),
			int(get_data(dialog, "id", -1))
		)
		var sentences: Array = get_data(dialog, "sentences", [])
		for sentence in sentences:
			var sentence_data: MDSTypes.Sentence = generator.create_sentence(
				dialog_data,
				get_data(sentence, "character_id", -1),
				get_data(sentence, "emotion_id", -1),
				get_data(sentence, "text", "")
			)
		#for sentence
	#for dialog
	
	return generator.mdsdata
