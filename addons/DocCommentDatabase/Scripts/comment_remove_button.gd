@tool
extends TextureButton
## The code for the button that removes the comment


## Called when the button is pressed
func _on_pressed() -> void:
	get_parent().get_parent().queue_free()
