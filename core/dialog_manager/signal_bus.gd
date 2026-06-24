class_name MDSManagerSignalBus extends Node

# Misc
signal error(String)
signal warning(String)
# Initialisation
signal parse_failed
signal parse_success
# Playing dialogs
signal dialog_created
signal dialog_ended
## Text 
signal sentence_event(signame:String)
signal sentence_new
## Characters
signal char_joined(info:Dictionary)
signal char_left(info:Dictionary)
signal char_changed(info:Dictionary)
## Variables
signal var_changed(info:Dictionary)
signal var_set(info:Dictionary)
