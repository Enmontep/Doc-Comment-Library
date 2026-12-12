@tool
extends Button
## The code for the default comment copy button


## Called when the button is pressed
func _on_pressed() -> void:
	DisplayServer.clipboard_set('## ')
