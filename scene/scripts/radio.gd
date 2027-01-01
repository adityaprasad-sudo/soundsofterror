extends Area3D

@export var audionode : Node3D
var count :int =0
@onready var audios := audionode.get_children()
func stopall() -> void:
	for audio in audios:
		if audio is AudioStreamPlayer3D:
			audio.stop()
func toggle() -> void:
	if audios.is_empty():
		return
	stopall()
	if audios[count] is AudioStreamPlayer3D:
		audios[count].play()
	count = (count + 1) % audios.size()
