class_name MDSTypes

# TODO: Add _to_json() methods
# TODO: Remove `elements` variable after _to_json
# TODO: Remove `extends MDSObject`?

# TODO: Maybe my idea with tyoes is useless? Check if there built 

class Element:	
	var json_alias: String
	var type 	  : int		# Variant.TYPE_*
	var value     : Variant
	
	func _init(a: String, t: int, v: Variant) -> void:
		json_alias = a
		type  	   = t
		value	   = v

	func _to_string() -> String:
		if (type == TYPE_ARRAY):
			var arr: String = ""
			for e in value:
				arr += e.to_string()
			return("Element(json_alias=%s, type=%d, array_size=%d, values=\n%s)" %
					[json_alias, type, value.size(), arr])
		else:
			return("Element(json_alias=%s, type=%d, value=%s)" % [json_alias, type, value])

	func _to_json() -> String:
		var json: String = ""
		
		return json

class MDSObject:
	var elements: Array[Element] = []

class Dialog extends MDSObject:
	var id       : Element
	var sentences: Element
	
	func _init(i: int) -> void:
		id		  = Element.new("dialog",   TYPE_INT  , i)
		sentences = Element.new("sentence", TYPE_ARRAY, []) 
		elements  = [id, sentences]
	
	func _to_string() -> String:
		return("Dialog(\n\tid=%s\n\tsentences=%s\n)" % [id, sentences])

class Sentence extends MDSObject:
	var character: Element
	var text	 : Element

	func _init(c: String, t: String) -> void:
		character = Element.new("character", TYPE_STRING, c)
		text	  = Element.new("text",	     TYPE_STRING, t)
		elements  = [character, text]
	
	func _to_string() -> String:
		return("Sentence(\n\tcharacter=%s\n\ttext=%s\n)" % [character, text])

class Character extends MDSObject:
	var alias   : Element
	var emotions: Element
	
	func add_emotion(e: Emotion) -> void:
		emotions.value.append(e)
	
	func _init(a: String) -> void:
		alias    = Element.new("alias",    TYPE_STRING, a)
		emotions = Element.new("emotions", TYPE_ARRAY,  [])
		elements = [alias, emotions]
	
	func _to_string() -> String:
		return("Character(\n\talias=%s\n\temotions=%s\n)" % [alias, emotions])
	
class Emotion extends MDSObject:
	var alias: Element
	var voice: Element
	var speed: Element
	var image: Element
	var font : Element
	
	func _init(a: String, v: String, s: float, i: String, f: String) -> void:
		alias = Element.new("alias", TYPE_STRING, a)
		voice = Element.new("voice", TYPE_STRING, v)
		speed = Element.new("speed", TYPE_FLOAT , s)
		image = Element.new("image", TYPE_STRING, i)
		font  = Element.new("font",  TYPE_STRING, f)
		elements = [voice, speed, image, font]

	func _to_string() -> String:
		return("Emotion(\n\talias=%s\n\tvoice=%s\n\tspeed=%s\n\timage=%s\n\tfont=%s\n)" % 
				[alias, voice, speed, image, font])
