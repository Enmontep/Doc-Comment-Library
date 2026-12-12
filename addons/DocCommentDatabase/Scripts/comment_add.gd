@tool
extends TextureButton
## The code that adds a comment

## The comment scene
@export var comment: PackedScene

## The container that holds the comments
@onready var v_box_container: VBoxContainer = $"../../ScrollContainer/VBoxContainer"


## Called when the button is pressed
func _on_pressed() -> void:
	# Stops if you can't make the comment
	if not comment.can_instantiate():
		return
	
	# Makes the comment
	var new_comment = comment.instantiate()
	v_box_container.add_child(new_comment)
