class_name MDSParser

func _init() -> void:
	pass

func get_data(from: Dictionary, key: String, default: Variant) -> Variant:
	var data = from.get(key, default)
	if (data == default):
		push_error("Got default value. Something may be wrong!")
		print("Error: key: ", key, " dict: ", from)
	return data

func parse_data(filepath: String) -> MDSTypes.MDSData:
	var data_string: String = self._read_file(filepath)
	if (data_string == ""):
		push_warning("MDSParser._read_file: returned an empty string!")
		return MDSTypes.MDSData.new()
	
	assert(JSON.parse_string(data_string) != {}, "")
	var data_dict: Dictionary = JSON.parse_string(data_string)
	if (data_dict == {}):
		push_warning("MDSParser: Got an empty dictionary after parsing the string!")
		return MDSTypes.MDSData.new()
	
	var data := MDSTypes.MDSData.new()
	var characters: Array = get_data(data_dict, "characters", [])
	for character in characters:
		var char_data: MDSTypes.Character = data.get_characters().create_character(
			get_data(character, "alias", "")
		)
		var emotions: Array = get_data(character, "emotions", [])
		for emotion in emotions:
			var emotion_data: MDSTypes.Emotion = char_data.create_emotion()
			emotion_data.update(
				get_data(emotion, "alias", ""),
				get_data(emotion, "voice", ""),
				get_data(emotion, "speed", 0.0),
				get_data(emotion, "image", ""),
				get_data(emotion, "font", "")
			)
		#for emotion
	#for character
	var dialogs: Array = get_data(data_dict, "dialogs", [])
	for dialog in dialogs:
		var dialog_data: MDSTypes.Dialog = data.get_dialogs().create_dialog(
			get_data(dialog, "id", -1),
			get_data(dialog, "alias", "")
		)
		var sentences: Array = get_data(dialog, "sentences", [])
		for sentence in sentences:
			var sentence_data: MDSTypes.Sentence = dialog_data.create_sentence()
			sentence_data.update(
				get_data(sentence, "char_alias", ""),
				get_data(sentence, "emotion_alias", ""),
				get_data(sentence, "text", "")
			)
		#for sentence
	#for dialog
	return data

func _read_file(filepath: String) -> String:
	var file: FileAccess = FileAccess.open(filepath, 1)
	var string_data: String = file.get_as_text()
	return string_data

#region RESOURCES_INSTANCING

func _instance_objects() -> void:
	pass

#endregion
