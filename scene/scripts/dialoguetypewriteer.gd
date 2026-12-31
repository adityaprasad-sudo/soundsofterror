extends RichTextLabel

@export var start : bool = false
@export var speed = 35
@export var type_sound : AudioStreamPlayer
@export var min_pitch : float = 0.85
@export var max_pitch : float = 1.15
@onready var timothy  : Timer = $Timer
var prog: float = 0.0
var typin: bool = false
func changetxt(mytext: String):
	text = mytext
func _ready() -> void:
	visible_characters = 0
	visibility_changed.connect(visibility)
	if start:
		start_typing()

func visibility() -> void:
	if is_visible_in_tree():
		start_typing()
	else:
		typin = false
		timothy.stop()
		visible_characters = 0
		if type_sound:
			type_sound.stop()

func start_typing(new_text: String = "") -> void:
	timothy.stop()
	if new_text != "":
		text = new_text
	prog = 0.0
	visible_characters = 0
	typin = true
	if not visible:
		visible = true

func _process(delta: float) -> void:
	if not typin:
		
		return

	var total := get_total_character_count()
	if total <= 0:
		typin = false
		return

	prog += speed * delta
	var nextcount := int(prog)

	if nextcount != visible_characters:
		visible_characters = min(nextcount, total)
		soundplay()

	if visible_characters >= total:
		if type_sound:
			type_sound.stop()
		typin = false
		timothy.start()

func soundplay() -> void:
	if type_sound == null:
		return

	var current_char := text[visible_characters - 1]
	if current_char == " " or current_char == "\n":
		return

	type_sound.pitch_scale = randf_range(min_pitch, max_pitch)
	type_sound.play()


func _on_timer_timeout() -> void:
	visible = false
