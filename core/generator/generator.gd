class_name MDSGenerator extends Node

var data: MDSTypes.MDSData

var current_character: MDSTypes.Character
var current_dialog   : MDSTypes.Dialog

var temp_emotion: MDSTypes.Emotion
var temp_dialog : MDSTypes.Dialog

# TODO: Success codes on methods

func _init() -> void:
	data = MDSTypes.MDSData.new()
	temp_emotion = null

func _ready() -> void:
	# TODO: Signals connection or other shit
	pass

func create_character(alias: String) -> MDSTypes.Character:
	var character = MDSTypes.Character.new(alias)
	data.get_characters().add_character(character)
	# TODO: Retunr character from data?
	return character

func create_emotion(
		character: MDSTypes.Character,
		alias: String,
		speed: float,
		image: String,
		voice: String,
		font: String
	) -> MDSTypes.Emotion:
	var emotion := MDSTypes.Emotion.new(alias, speed, font, voice, image)
	
	temp_emotion = emotion
	return emotion
	
func create_dialog(alias: String = "") -> void:
	var dialog := MDSTypes.Dialog.new(data.dialogs.get_latest_id(), alias)
	data.dialogs.add_dialog(dialog)

func flush_emotion(character_alias: String) -> void:
	if !temp_emotion:
		push_warning("`temp_emotion` is empty")
		return
	data.get_character(character_alias).add_emotion(temp_emotion)
	temp_emotion = null

func append_emotion_to_character(char: MDSTypes.Character, emotion: MDSTypes.Emotion) -> void:
	char.add_emotion(emotion)

func clear_data() -> void:
	data = MDSTypes.MDSData.new() 

func save_data(prettify: bool) -> void:
	var file: FileAccess = FileAccess.open(data.get_filename(), FileAccess.WRITE)
	file.store_string(JSON.stringify(data, "\t" if prettify else ""))

func print_data() -> void:
	print(JSON.stringify(data.to_dict(), "\t"))
