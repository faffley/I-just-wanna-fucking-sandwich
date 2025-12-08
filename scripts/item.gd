class_name Item extends Resource

@export var item_name: String = ""
@export var icon: Texture2D
@export var description: String = ""

@export var is_fruit = false
@export var is_edible = false
@export var is_knife = false
@export var hardness = -1
@export var is_consumable = false #Is it consumed after interacting
@export var in_inventory = false
#Add an interaction dictionary to item? Or have a global dictionary?
