extends Node
#Have the first slot always be your knife/hand. It's an upgrading slot,
#The player should never be without a "knife". 
var item_list: Array[Item]

@onready var item_menu = get_node("ColorRect/Inventory")
@onready var selected_item = get_node("SelectedItem")

#Can use node groups to get slots
var slots: Array[InventorySlot] = []
@export var INVENTORY_SIZE = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Start with base knife: hand
	var hand = load("res://resources/items/hand.tres")

	var steel_knife = load("res://resources/items/steel_knife.tres")

	item_list = [hand, steel_knife]
	var inv_slot = item_menu.get_node("Slot")
#	preload("res://scenes/inventory/slot.tscn")
	for n in range(INVENTORY_SIZE):
		var new_slot = inv_slot.duplicate()
		new_slot.show()
		item_menu.add_child(new_slot)
		
		if n < item_list.size():
			new_slot.change_item(item_list[n])
		slots.append(new_slot)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func get_current_item() -> Item:
	return selected_item.curr_item
