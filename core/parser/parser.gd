class_name MDSParser

func _init() -> void:
	pass

func parse_data(filepath: String) -> MDSTypes.MDSData:
	var data_string: String = self._read_file(filepath)
	if (data_string == ""):
		push_error("_read_file returned an empty string!")
		return null
	
	var data_dict = JSON.parse_string(data_string)
	if (data_dict == null):
		push_error("_read_file failed to parse file into dictionary!")
		return null
	
	var data := MDSTypes.MDSData.new()
	var characters: Array = (data_dict as Dictionary).get("characters")
	for character in characters:
		var char_data: MDSTypes.Character = data.get_characters().create_character(character.get("alias"))
		var emotions: Array = (character.get("emotions"))
		for emotion in emotions:
			var emotion_data: MDSTypes.Emotion = char_data.create_emotion()
			emotion_data.update(
				emotion.get("alias"),
				emotion.get("voice"),
				emotion.get("speed"),
				emotion.get("image"),
				emotion.get("font"))
	var dialogs: Array = (data_dict as Dictionary).get("dialogs")
	#iterate over dialogs
	for dialog in dialogs:
		#create dialogs
		var dialog_data: MDSTypes.Dialog = data.get_dialogs().create_dialog(dialog.get("alias"))
		#iterate over dialogs
		var sentences: Array = dialog.get("sentences")
		for sentence in sentences:
			var sentence_data: MDSTypes.Sentence = dialog_data.create_sentence()
			sentence_data.update(sentence.get("char_alias"), sentence.get("emotion"), sentence.get("text"))
		
	return data
	
func _read_file(filepath: String) -> String:
	var file: FileAccess = FileAccess.open(filepath, 1)
	var data: String = file.get_as_text()
	return data 

#region RESOURCES_INSTANCING

func _instant_voices() -> void:
	pass

func _instance_images() -> void:
	pass

func _instance_fonts() -> void:
	pass

#endregion
