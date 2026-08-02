@tool
class_name MDSTest extends EditorScript

func _run() -> void:
	print("Generator test"); test_generator()
	print("Parser test");    test_parser()

func test_generator() -> void:
	
	# GUI.Buttons.NewDialog
	# GUI.characters.buttons.create_character
	# GUI.characters.character.emotions.buttons.create_emotion
	# GUI.characters.character.emotions.buttons.(on field update)
	# GUI.dialogs.buttons.create_dialog
	# GUI.dialogs.dialog.create_sentence
	# GUI.dialogs.dialog.(on sentence update)
	# GUI.Buttins.SaveAt
	
	var generator := MDSGenerator.new()
	
	# Data settings
	generator.set_base_path("res://addons/mds/examples/1/dialogs_data/characters")
	generator.set_appear_animation(false)
	generator.set_text_animation(false)
	# Characters
	var character: MDSTypes.Character = generator.create_character("Barney")
	var emotion: MDSTypes.Emotion = generator.create_emotion(character)
	generator.update_emotion(
		emotion, "happy-1",
		"barney/voice.mp3", 0.01,
		"barney/2.png",
		"barney/font.ttf"
	)
	generator.create_emotion(
		character, "happy-2", 
		"barney/voice.mp3", 0.01,
		"barney/1.png",
		"barney/font.ttf"
	)
	
	character = generator.create_character("Reimu")
	generator.create_emotion(
		character, "Drunk",
		"reimu/voice.mp3", 0.07, 
		"reimu/01.png",
		"reimu/font.ttf"
	)
	generator.create_emotion(
		character, "Vomit",
		"reimu/voice.mp3", 0.05,
		"reimu/02.png",
		"reimu/font.ttf"
	)
	generator.create_emotion(
		character, "Post-vomit",
		"reimu/voice.mp3", 0.015,
		"reimu/03.png",
		"reimu/font.ttf"
	)
	
	# Dialog
	var dialog: MDSTypes.Dialog = generator.create_dialog("New Arrival")
	var sentence: MDSTypes.Sentence = generator.create_sentence(dialog)
	generator.update_sentence(
		sentence, 0, 0, "What's poppin' gamer"
	)
	generator.create_sentence(
		dialog, 0, 1, "How does life lifing?"
	)
	generator.create_sentence(
		dialog, 0, 0, "Is sometime sometimesing?"
	)
	generator.create_sentence(
		dialog, 1, 0, "Huh?"
	)
	generator.create_sentence(
		dialog, 1, 1, "*vomits*"
	)
	generator.create_sentence(
		dialog, 1, 2, "Bleh. Anyways, what we were talking about?"
	)
	
	# Output
	generator.print_data()
	var path: String = "res://addons/mds/tests/results/"
	var name: String = "long_dialog.json"
	generator.save_data(path, name)
	generator.save_data("res://addons/mds/examples/1/dialogs_data/", "dialog.json")
	
func test_parser() -> void:
	var parser := MDSParser.new()
	var data: MDSTypes.MDSData = parser.parse_data("res://addons/mds/tests/results/long_dialog.json")
	if data:
		print("Parser result:")
		data.print_data()
		data = null
	
	print("Empty dict")
	data = parser.parse_data("res://addons/mds/tests/test_data_empty.json")
	if data:
		print("Parser result:")
		data.print_data()
		data = null
	
	print("Empty file")
	data = parser.parse_data("res://addons/mds/tests/test_data_emptier.json")
	if data:
		print("Parser result:")
		data.print_data()
		data = null
