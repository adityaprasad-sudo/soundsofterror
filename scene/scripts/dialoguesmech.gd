extends Control

var count = 0

func _ready() -> void:
	pass 

func _unhandled_input(event: InputEvent) -> void:
	var node = get_node("GridContainer")
	var childern = []
	for c in node.get_children():
		if c is Button:
			childern.append(c)
	var number = childern.size()
	if event.is_action_pressed("dialogueup"):
			count = count - 1
			if count < 0:
				count = number - 1
			for c in childern:
				c.text = c.normaltxt
			childern[count].text = childern[count].aftertext
		
	elif event.is_action_pressed("dialoguedown"):
			count = count + 1
			if count >= number:
				count = 0
			for c in childern:
				c.text = c.normaltxt
			childern[count].text = childern[count].aftertext
