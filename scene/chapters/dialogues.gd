extends Button


var normaltxt = 'Settings'
var aftertext = '▮Settings'
func _ready() -> void:
	text = normaltxt
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
func _on_mouse_entered() -> void:
	text = aftertext
func _on_mouse_exited() -> void:
	text = normaltxt	
