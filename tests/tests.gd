@tool
class_name MDSTest extends EditorScript

var tests: Array[Callable] = [test_characters, test_dialogs, test_mdsdata, test_generator]

func _run() -> void:
	#_run_all()
	#test_dialogs()
	test_generator()
	
func _run_all() -> void:
	var i: int = 1
	for test in tests:
		print("Test %d" % [i])
		test.call()
		i += 1

func test_characters() -> void:
	var characters := MDSTypes.Characters.new()
	var temp_character: MDSTypes.Character
	var temp_emotion  : MDSTypes.Emotion
	
	temp_character = MDSTypes.Character.new("Hero")
	temp_emotion = MDSTypes.Emotion.new("Happy", "path_voice", 0.1, "path_image", "path_font")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes.Emotion.new("Angry", "path_voice", 0.1, "path_image", "path_font")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)
	
	temp_character = MDSTypes.Character.new("Fren")
	temp_emotion = MDSTypes.Emotion.new("Happy", "path_voice", 0.1, "path_image", "path_font")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes.Emotion.new("Angry", "path_voice", 0.1, "path_image", "path_font")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)
	
	print(JSON.stringify(characters.to_dict(), "\t")) # pretty
	#print(characters.to_dict()) # unpretty
	
func test_dialogs() -> void:
	var dialogs:= MDSTypes.Dialogs.new()
	var temp_dialog  : MDSTypes.Dialog
	var temp_sentence: MDSTypes.Sentence
	
	temp_dialog = MDSTypes.Dialog.new(-1, "First contact")
	temp_sentence = MDSTypes.Sentence.new("Hero", "Abrrbrbbrbrbrbrbrbrbrb")
	temp_dialog.add_sentence(temp_sentence)
	temp_sentence = MDSTypes.Sentence.new("Fren", "AOAOOAOAAOA FENT")
	temp_dialog.add_sentence(temp_sentence)
	dialogs.add_dialog(temp_dialog)
	
	print(JSON.stringify(dialogs.to_dict(), "\t")) # pretty
	#print(dialogs.to_dict()) # unpretty

func test_mdsdata() -> void:
	var dialogs := MDSTypes.Dialogs.new()
	var temp_dialog  : MDSTypes.Dialog
	var temp_sentence: MDSTypes.Sentence
	
	temp_dialog = MDSTypes.Dialog.new(-1, "First")
	temp_sentence = MDSTypes.Sentence.new("Hero", "Abrrbrbbrbrbrbrbrbrbrb")
	temp_dialog.add_sentence(temp_sentence)
	temp_sentence = MDSTypes.Sentence.new("Fren", "AOAOOAOAAOA FENT")
	temp_dialog.add_sentence(temp_sentence)
	dialogs.add_dialog(temp_dialog)
	
	var characters := MDSTypes.Characters.new()
	
	var temp_character: MDSTypes.Character
	var temp_emotion  : MDSTypes.Emotion
	
	temp_character = MDSTypes.Character.new("Hero")
	temp_emotion = MDSTypes.Emotion.new("Happy", "path_voice", 0.1, "path_image", "path_font")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes.Emotion.new("Angry", "path_voice", 0.1, "path_image", "path_font")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)
	
	temp_character = MDSTypes.Character.new("Fren")
	temp_emotion = MDSTypes.Emotion.new()
	temp_emotion
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes.Emotion.new("Angry", "path_voice", 0.1, "path_image", "path_font")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)

	var mdsdata := MDSTypes.MDSData.new()
	mdsdata.set_filename("test_filename")
	mdsdata.characters = characters
	mdsdata.dialogs    = dialogs
	
	print("Datafile: %s" % [mdsdata.get_filename()])
	#print(JSON.stringify(mdsdata.to_dict(), "\t")) # beautiful
	print(mdsdata.to_dict()) # ugly

func test_generator() -> void:
	# GUI._init
	var generator := MDSGenerator.new()
	# GUI.characters.buttons.create_character
	var character: MDSTypes.Character = generator.create_character("Barney")
	# GUI.characters.character.emotions.buttons.create_emotion
	var emotion: MDSTypes.Emotion = generator.create_emotion(character)
	# GUI.characters.character.emotions.buttons.(on field update)
	generator.update_emotion(emotion, "Happy", "path_voice", 0.1, "path_image", "path_font")
	# GUI.dialogs.buttons.create_dialog
	var dialog: MDSTypes.Dialog = generator.create_dialog("New Arrival")
	# GUI.dialogs.dialog.create_sentence
	var sentence: MDSTypes.Sentence = generator.create_sentence(dialog)
	# GUI.dialogs.dialog.(on sentence update)
	generator.update_sentence(sentence, "Barney", "Happy", "What's poppin' gamer")
	
	#generator.print_data()
	generator.save_data("~/.", true)
