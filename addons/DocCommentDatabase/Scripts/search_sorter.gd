@tool
extends VBoxContainer
## The code for the search feature

## The search bar
@onready var _text_edit: TextEdit = $"../../HBoxContainer/TextEdit"


## Called every frame the node processes
func _process(delta: float) -> void:
	# Filters the comments that contain the inputed text
	if _text_edit:
		for child in get_children():
			child.visible = _text_edit.text in child.name or _text_edit.text == ''
