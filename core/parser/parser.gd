class_name MDSParser

# TODO: ? Make static

func _init() -> void:
	pass

func parse_data(filepath: String) -> MDSTypes.MDSData:
	var data_string: String = self._read_file(filepath)
	if (data_string == ""):
		push_warning("MDSParser._read_file: returned an empty string!")
		return MDSTypes.MDSData.new()
	
	var data_dict: Dictionary = {} if JSON.parse_string(data_string) == null else JSON.parse_string(data_string)
	if (data_dict == {}):
		push_warning("MDSParser: Got an empty dictionary after parsing the string!")
		return MDSTypes.MDSData.new()
	
	var data := MDSTypes.MDSData.new()
	var characters: Array = (data_dict as Dictionary).get("characters", [])
	for character in characters:
		var char_data: MDSTypes.Character = data.get_characters().create_character(character.get("alias", ""))
		var emotions: Array = (character.get("emotions", []))
		for emotion in emotions:
			var emotion_data: MDSTypes.Emotion = char_data.create_emotion()
			emotion_data.update(
				emotion.get("alias", ""),
				emotion.get("voice", ""),
				emotion.get("speed", 0.1),
				emotion.get("image", ""),
				emotion.get("font", ""))
		#for emotion
	#for character
	var dialogs: Array = (data_dict as Dictionary).get("dialogs", [])
	for dialog in dialogs:
		var dialog_data: MDSTypes.Dialog = data.get_dialogs().create_dialog(dialog.get("alias", ""))
		var sentences: Array = dialog.get("sentences", [])
		for sentence in sentences:
			var sentence_data: MDSTypes.Sentence = dialog_data.create_sentence()
			sentence_data.update(
				sentence.get("char_alias", ""),
				sentence.get("emotion_alias", ""),
				sentence.get("text", ""))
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
