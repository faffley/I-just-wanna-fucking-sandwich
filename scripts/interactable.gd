extends Sprite2D
class_name Interactable

#This is the class of items in the overworld, not yet picked up, if they are 
#pickupable. 

#There will be things that are both interactable an inventory items
#How should we handle that?

signal on_clicked(which)

@export var interactions: Dictionary[Item, String]



func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			#Use an interaction manager to figure this out
			on_clicked.emit(self)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("Interactables")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
