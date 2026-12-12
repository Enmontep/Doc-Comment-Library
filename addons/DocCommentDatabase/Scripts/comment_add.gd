@tool
extends TextureButton

@export var comment: PackedScene

func _on_pressed() -> void:
	if not comment.can_instantiate():
		return
	var new_comment = comment.instantiate()
	add_sibling(new_comment)
	move_to_front()
