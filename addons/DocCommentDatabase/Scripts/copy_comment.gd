@tool
extends Button
## The code for the copy button

## The comment for the button
@onready var _comment: TextEdit = $"../Comment"


## Called when the button is pressed
func _on_pressed() -> void:
	DisplayServer.clipboard_set('## '+_comment.text)
