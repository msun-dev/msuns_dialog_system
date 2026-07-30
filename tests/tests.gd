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
	
	# Characters
	var character: MDSTypes.Character = generator.create_character("Barney")
	var emotion: MDSTypes.Emotion = generator.create_emotion_empty(character)
	generator.update_emotion(
		emotion, "happy-1",
		"res://addons/mds/examples/1/dialogs_data/characters/barney/voice.mp3", 0.01,
		"image",
		"res://addons/mds/examples/1/dialogs_data/characters/barney/font.ttf"
	)
	generator.create_emotion(
		character, "happy-2", 
		"res://addons/mds/examples/1/dialogs_data/characters/barney/voice.mp3", 0.01,
		"image",
		"res://addons/mds/examples/1/dialogs_data/characters/barney/font.ttf"
	)
	
	character = generator.create_character("Reimu")
	generator.create_emotion(
		character, "Drunk",
		"res://addons/mds/examples/1/dialogs_data/characters/reimu/voice.mp3", 0.07, 
		"image", 
		"res://addons/mds/examples/1/dialogs_data/characters/reimu/font.ttf"
	)
	generator.create_emotion(
		character, "Vomit",
		"res://addons/mds/examples/1/dialogs_data/characters/reimu/voice.mp3", 0.05,
		"path_image",
		"res://addons/mds/examples/1/dialogs_data/characters/reimu/font.ttf"
	)
	generator.create_emotion(
		character, "Post-vomit",
		"res://addons/mds/examples/1/dialogs_data/characters/reimu/voice.mp3", 0.02,
		"path_image",
		"res://addons/mds/examples/1/dialogs_data/characters/reimu/font.ttf"
	)
	
	# Dialog
	var dialog: MDSTypes.Dialog = generator.create_dialog("New Arrival", 0)
	var sentence: MDSTypes.Sentence = generator.create_sentence_empty(dialog)
	generator.update_sentence(
		sentence, "Barney", "happy-1", 
		"What's poppin' gamer"
	)
	generator.create_sentence(
		dialog, "Barney", "happy-2",
		"How does life lifing?"
	)
	generator.create_sentence(
		dialog, "Barney", "happy-1",
		"Is sometime sometimesing?"
	)
	generator.create_sentence(
		dialog, "Reimu", "Drunk",
		"Huh?"
	)
	generator.create_sentence(
		dialog, "Reimu", "Vomit",
		"*vomits*"
	)
	generator.create_sentence(
		dialog, "Reimu", "Post-vomit",
		"Bleh. Now I feel better. Anyways, what we were talking about?"
	)
	
	# Output
	generator.print_data()
	var path: String = "res://addons/mds/tests/results/"
	var name: String = "long_dialog.json"
	generator.save_data(path, name)
	print("Saved file at: ", path, " as ", name)
	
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
