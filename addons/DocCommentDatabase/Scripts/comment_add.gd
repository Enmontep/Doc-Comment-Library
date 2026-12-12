@tool
extends TextureButton

@export var comment: PackedScene
@onready var v_box_container: VBoxContainer = $"../../ScrollContainer/VBoxContainer"


func _on_pressed() -> void:
	if not comment.can_instantiate():
		return
	var new_comment = comment.instantiate()
	v_box_container.add_child(new_comment)
