extends Node

# TODO: [c] Controls
# TODO: [c] Avatars
# TODO: [c] Custom dialogplayer node (inherited)

func _ready() -> void:
	MDSManager.load_data("res://addons/mds/tests/results/long_dialog.json")
	MDSManager.set_dialog(0)
	MDSManager.play_dialog()
	#MDSManager.set_and_play_dialog(id)

func _process(delta: float) -> void:
	pass
