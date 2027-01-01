extends Area3D
var currentline :String =""
var done: bool=false

@export var dialogue :RichTextLabel
@export var horrorbeat :AudioStreamPlayer
func _ready() -> void:
	body_entered.connect(playerenter)
	body_exited.connect(playerout)
func showtypewriter(line: String) -> void:
	if currentline == line:
		return
	currentline = line
	dialogue.text = line
	dialogue.visible_characters = 0
	dialogue.start_typing()
func playerenter(body: Node3D) -> void:
	if not body.is_in_group("player") or done:
		return
	if Chapter1Variables.checkoutmap == true:
		done = true
		showtypewriter("...That's my road. That's my place...")
		horrorbeat.play()
		await horrorbeat.finished
		showtypewriter("Probably a realtor. Right?")

func playerout(body: Node3D) -> void:
	if not body.is_in_group("player"):
		return
	Chapter1Variables.checkoutmap = false
