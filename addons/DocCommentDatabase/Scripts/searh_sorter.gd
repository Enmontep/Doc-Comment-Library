@tool
extends VBoxContainer

@onready var text_edit: TextEdit = $"../TextEdit"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for child in get_children():
		if child is TextureButton:
			continue
		child.visible = text_edit.text in child.name or text_edit.text == ''
