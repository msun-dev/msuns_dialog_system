class_name MDSManagerSignalBus extends Node

# Misc
#signal error(String)
#signal warning(String)
# Playing dialogs
signal dialog_started(id: int) # Emits id of started dilaog
signal dialog_ended  (id: int) # Emits id of ended dialog
# Characters
signal character_changed(id: int) # Emits character id when it changes
## Emotions
signal emotion_changed(emotion_id: int, character_id: int) # Emits ids when emotion changed
## Sentences
signal sentence_new  (id: int) # Emits id of sentence when it appears
signal sentence_shown(id: int) # Emits id of sentence when its fully visible
#signal sentence_event(event_name: String) # Sentence event
