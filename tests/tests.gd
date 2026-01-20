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

func test_1() -> void:
		# Character gen test
		# DELETE
	var char_gen = MDSGenerator.new()
	var character: MDSTypes.Character = char_gen.create_character("Testella")
	var emotion:   MDSTypes.Emotion = char_gen.create_emotion(
		"Happy", 0.1, "image_path", "voice_path", "font_path"
	)

	char_gen.flush_emotion(character.get_alias())
	
	character = char_gen.create_character("Fooster")
	emotion = char_gen.create_emotion(
		"Happy", 0.1, "image_path", "voice_path", "font_path"
	)
	char_gen.flush_emotion(character.get_alias())
	emotion = char_gen.create_emotion(
		"Angry", 0.1, "image_path", "voice_path", "font_path"
	)
	char_gen.add_emotion(character, emotion)
	
	var json = JSON.new()
	json.from_native(character, true)
	print(json.data)
	
	char_gen.print_characters()

func test_characters() -> void:
	var characters := MDSTypes.Characters.new()
	var temp_character: MDSTypes.Character
	var temp_emotion  : MDSTypes.Emotion
	
	temp_character = MDSTypes.Character.new("Hero")
	temp_emotion = MDSTypes.Emotion.new("Happy", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes.Emotion.new("Angry", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)
	
	temp_character = MDSTypes.Character.new("Fren")
	temp_emotion = MDSTypes.Emotion.new("Happy", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes.Emotion.new("Angry", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)
	
	print(JSON.stringify(characters.to_dict(), "\t")) # pretty
	#print(characters.to_dict()) # unpretty
	
func test_dialogs() -> void:
	var dialogs:= MDSTypes.Dialogs.new()
	var temp_dialog  : MDSTypes.Dialog
	var temp_sentence: MDSTypes.Sentence
	
	temp_dialog = MDSTypes.Dialog.new(1, "First contact")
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
	
	temp_dialog = MDSTypes.Dialog.new(1)
	temp_sentence = MDSTypes.Sentence.new("Hero", "Abrrbrbbrbrbrbrbrbrbrb")
	temp_dialog.add_sentence(temp_sentence)
	temp_sentence = MDSTypes.Sentence.new("Fren", "AOAOOAOAAOA FENT")
	temp_dialog.add_sentence(temp_sentence)
	dialogs.add_dialog(temp_dialog)
	
	var characters := MDSTypes.Characters.new()
	var temp_character: MDSTypes.Character
	var temp_emotion  : MDSTypes.Emotion
	
	temp_character = MDSTypes.Character.new("Hero")
	temp_emotion = MDSTypes.Emotion.new("Happy", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes.Emotion.new("Angry", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)
	
	temp_character = MDSTypes.Character.new("Fren")
	temp_emotion = MDSTypes.Emotion.new("Happy", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes.Emotion.new("Angry", 0.1, "path_font", "path_voice", "path_image")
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
	var generator := MDSGenerator.new()
	var character: MDSTypes.Character = generator.create_character("Barney")
	generator.create_emotion(
		"Barney", "Happy", 0.1, "image_path", "voice_path", "font_path"
	)
	generator.flush_emotion(character.get_alias())
	
	
	generator.print_data()
