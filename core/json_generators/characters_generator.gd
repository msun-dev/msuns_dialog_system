class_name MDSCharacterGenerator extends Node

var characters: Array[MDSTypes.Character]

func _init() -> void:
	pass

func _ready() -> void:
	pass

func create_character(alias: String) -> MDSTypes.Character:
	characters.append(MDSTypes.Character.new(alias))
	return characters.back()
	#var c = MDSTypes.Character.new(alias)
	#characters.append(c)
	#return (characters.size() - 1)

func create_emotion(alias: String, voice: String, speed: float, image: String, font: String) -> MDSTypes.Emotion:
	#DirAccess.file_exists
	var emotion = MDSTypes.Emotion.new(alias, voice, speed, image, font)
	return emotion

func add_emotion(char: MDSTypes.Character, emotion: MDSTypes.Emotion) -> void:
	char.add_emotion(emotion)

func generate_json() -> void:
	var json = JSON.new()
	for character in characters:
		pass

func print_characters() -> void:
	print("characters size: ", characters.size())
	for character in characters:
		print(character); print("---")
