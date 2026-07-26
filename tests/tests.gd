@tool
class_name MDSTest extends EditorScript

func _run() -> void:
	print("Generator test"); test_generator()
	print("Parser test");    test_parser()

func test_generator() -> void:
	# GUI.Buttons.NewDialog
	var generator := MDSGenerator.new()
	# GUI.characters.buttons.create_character
	var character: MDSTypes.Character = generator.create_character("Barney")
	# GUI.characters.character.emotions.buttons.create_emotion
	var emotion: MDSTypes.Emotion = generator.create_emotion(character)
	# GUI.characters.character.emotions.buttons.(on field update)
	generator.update_emotion(emotion, "Happy", "path_voice", 0.1, "path_image", "path_font")
	# GUI.dialogs.buttons.create_dialog
	var dialog: MDSTypes.Dialog = generator.create_dialog(1, "New Arrival")
	# GUI.dialogs.dialog.create_sentence
	var sentence: MDSTypes.Sentence = generator.create_sentence(dialog)
	# GUI.dialogs.dialog.(on sentence update)
	generator.update_sentence(sentence, "Barney", "Happy", "What's poppin' gamer")
	# 
	generator.print_data()
	# GUI.Buttins.SaveAt
	var path: String = "res://addons/mds/tests/results/"
	var name: String = "data_file.json"
	generator.save_data(path, name)
	print("Saved file at: ", path, " as ", name)
	
func test_parser() -> void:
	var parser := MDSParser.new()
	var data: MDSTypes.MDSData = parser.parse_data("/home/msun/Desktop/life/programming/godot/4.5/video_subtitles/addons/mds/tests/test_data.json")
	if data:
		data.print_data()
		data = null
	
	data = parser.parse_data("/home/msun/Desktop/life/programming/godot/4.5/video_subtitles/addons/mds/tests/test_data_empty.json")
	if data:
		data.print_data()
		data = null
	
	data = parser.parse_data("/home/msun/Desktop/life/programming/godot/4.5/video_subtitles/addons/mds/tests/test_data_emptier.json")
	if data:
		data.print_data()
		data = null
