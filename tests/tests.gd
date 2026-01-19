@tool
class_name MDSTest extends EditorScript

var tests: Array[Callable] = [test_characters, test_dialogs, test_mdsdata]

func _run() -> void:
	#for test in tests:
		#test.call()
	test_mdsdata()

func test_1() -> void:
		# Character gen test
	var char_gen = MDSCharacterGenerator.new()
	var character: MDSTypes.Character = char_gen.create_character("Testella")
	var emotion:   MDSTypes.Emotion = char_gen.create_emotion(
			"Happy", "path_to_voice", 0.1, "path_to_image", "path_to_font")

	char_gen.add_emotion(character, emotion)
	
	character = char_gen.create_character("Fooster")
	emotion = char_gen.create_emotion(
		"Happy", "path", 0.1, "path", "path"
	)
	char_gen.add_emotion(character, emotion)
	emotion = char_gen.create_emotion(
		"Angry", "path", 0.1, "path", "path"
	)
	char_gen.add_emotion(character, emotion)
	
	var json = JSON.new()
	json.from_native(character, true)
	print(json.data)
	
	char_gen.print_characters()

func test_characters() -> void:
	var characters := MDSTypes2.Characters.new()
	var temp_character: MDSTypes2.Character
	var temp_emotion  : MDSTypes2.Emotion
	
	temp_character = MDSTypes2.Character.new("Hero")
	temp_emotion = MDSTypes2.Emotion.new("Happy", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes2.Emotion.new("Angry", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)
	
	temp_character = MDSTypes2.Character.new("Fren")
	temp_emotion = MDSTypes2.Emotion.new("Happy", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes2.Emotion.new("Angry", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)
	
	print(JSON.stringify(characters.to_dict(), "\t")) # pretty
	#print(characters.to_dict()) # unpretty
	
func test_dialogs() -> void:
	var dialogs := MDSTypes2.Dialogs.new()
	var temp_dialog  : MDSTypes2.Dialog
	var temp_sentence: MDSTypes2.Sentence
	
	temp_dialog = MDSTypes2.Dialog.new(1)
	temp_sentence = MDSTypes2.Sentence.new("Hero", "Abrrbrbbrbrbrbrbrbrbrb")
	temp_dialog.add_sentence(temp_sentence)
	temp_sentence = MDSTypes2.Sentence.new("Fren", "AOAOOAOAAOA FENT")
	temp_dialog.add_sentence(temp_sentence)
	dialogs.add_dialog(temp_dialog)
	
	print(JSON.stringify(dialogs.to_dict(), "\t")) # pretty
	#print(dialogs.to_dict()) # unpretty

func test_mdsdata() -> void:
	var dialogs := MDSTypes2.Dialogs.new()
	var temp_dialog  : MDSTypes2.Dialog
	var temp_sentence: MDSTypes2.Sentence
	
	temp_dialog = MDSTypes2.Dialog.new(1)
	temp_sentence = MDSTypes2.Sentence.new("Hero", "Abrrbrbbrbrbrbrbrbrbrb")
	temp_dialog.add_sentence(temp_sentence)
	temp_sentence = MDSTypes2.Sentence.new("Fren", "AOAOOAOAAOA FENT")
	temp_dialog.add_sentence(temp_sentence)
	dialogs.add_dialog(temp_dialog)
	
	var characters := MDSTypes2.Characters.new()
	var temp_character: MDSTypes2.Character
	var temp_emotion  : MDSTypes2.Emotion
	
	temp_character = MDSTypes2.Character.new("Hero")
	temp_emotion = MDSTypes2.Emotion.new("Happy", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes2.Emotion.new("Angry", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)
	
	temp_character = MDSTypes2.Character.new("Fren")
	temp_emotion = MDSTypes2.Emotion.new("Happy", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	temp_emotion = MDSTypes2.Emotion.new("Angry", 0.1, "path_font", "path_voice", "path_image")
	temp_character.emotions.append(temp_emotion)
	characters.add_character(temp_character)

	var mdsdata := MDSTypes2.MDSData.new()
	mdsdata.characters = characters
	mdsdata.dialogs    = dialogs
	
	#print(JSON.stringify(mdsdata.to_dict(), "\t")) # beautiful
	print(mdsdata.to_dict()) # ugly
