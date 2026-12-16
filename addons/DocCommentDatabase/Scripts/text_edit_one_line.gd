@tool
extends TextEdit
## The code for the text edits that should only have one line of text


## Called whenever the player inputs something
func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.physical_keycode == KEY_ENTER:
			release_focus()
