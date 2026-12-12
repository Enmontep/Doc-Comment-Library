@tool
extends VBoxContainer
## The code for the search feature

## The search bar
@onready var text_edit: TextEdit = $"../../HBoxContainer/TextEdit"


## Called every frame the node processes
func _process(delta: float) -> void:
	# Filters the comments that contain the inputed text
	if text_edit:
		for child in get_children():
			child.visible = text_edit.text in child.name or text_edit.text == ''
