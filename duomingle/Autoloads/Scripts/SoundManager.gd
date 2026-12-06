extends Node2D

@export var sfxContainer: Node
@export  var musicContainer: Node
var activeMusicStream: AudioStreamPlayer

func playSfx(Name: String):
	var sfxToPlay: AudioStreamPlayer
	for sound in sfxContainer.get_children():
		if sound.name == Name:
			sfxToPlay = sound
			return
		continue
	sfxToPlay.play()

func playMusic(audioName: String, skipRestart: bool = false, fromPosition:= 0.0)-> void:
	if skipRestart and activeMusicStream and activeMusicStream.name == audioName and activeMusicStream.bus == "Music":
		return
	
	var activeMusicStream = musicContainer.get_node(audioName)
	activeMusicStream.play(fromPosition)






	
