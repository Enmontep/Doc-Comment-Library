@tool
extends VBoxContainer

@onready var text_edit: TextEdit = $"../../HBoxContainer/TextEdit"


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#if text_edit:
		#for child in get_children():
			#child.visible = text_edit.text in child.name or text_edit.text == ''
