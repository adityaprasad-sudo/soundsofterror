extends TabBar

@export var graphicsoptions: Area3D

func _on_tab_clicked(tab: int) -> void:
	if(tab == 0):
		graphicsoptions.visible = true
	else:
		graphicsoptions.visible = false	
	
