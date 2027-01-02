extends Area3D
var array = []
var number = 4
@export var group1 : Node3D
@export var group2 : Node3D
@export var group3 : Node3D
@export var group4 : Node3D
var count = 0
@onready var hand = get_tree().root.find_child("Hand", true, false)

func _ready() -> void:
	pass
func removerfrominven(item: Node):
	var idx := Chapter1Variables.inventory.find(item)
	if idx != -1:
		Chapter1Variables.inventory[idx] = null
	item.queue_free()
func _process(delta: float) -> void:
	if hand.has_node("Grocerybag") || hand.has_node("Grocerybag2") || hand.has_node("Grocerybag3") || hand.has_node("Grocerybag4"):
		array = hand.get_children()
	if count == 4:
		Chapter1Variables.fridgedone = true

func toggle():
	if not array.is_empty():
		for item in array:
			if item.name == "Grocerybag":
				group1.visible = true
				count += 1
				removerfrominven(item)
			elif item.name == "Grocerybag2":
				group2.visible = true
				count += 1
				removerfrominven(item)
			elif item.name == "Grocerybag3":
				group3.visible = true
				count += 1
				removerfrominven(item)
			elif item.name == "Grocerybag4":
				group4.visible = true
				count += 1
				removerfrominven(item)
		array = []
