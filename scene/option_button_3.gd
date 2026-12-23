extends Button

@export var options: Array[String] = ["Low", "Mid", "High"]
@export var current_index: int = 2

signal option_changed(new_value: String, index: int)

func _ready() -> void:
	text = options[current_index]
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	current_index = (current_index + 1) % options.size()
	text = options[current_index]
	option_changed.emit(options[current_index], current_index)
