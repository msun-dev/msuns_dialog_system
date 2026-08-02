extends Node

# TODO: [c] Controls

func _ready() -> void:
	var t = get_tree().create_timer(0.5)
	await t.timeout
	MDSManager.load_data("res://addons/mds/examples/1/dialogs_data/dialog.json")
	MDSManager.set_dialog(0)
	MDSManager.play_dialog()
	#MDSManager.set_and_play_dialog(id)

func _process(delta: float) -> void:
	pass
