@tool
extends TextureButton
## The code for the comment mover

## the parent node of all of the comments
var _comment_list: Node

## The index of the comment
var _comment_index: int

## The comment main node
@onready var _doc_comment_item: Control = $"../.."


## Called every frame the node processes
func _process(delta: float) -> void:
	_comment_list = _doc_comment_item.get_parent()
	_comment_index = _doc_comment_item.get_index()
	if button_pressed:
		_doc_comment_item.get_child(0).global_position.y = get_global_mouse_position().y-10
		var temp_index = _doc_comment_item.get_child(0).global_position.y - 200
		temp_index /= 100
		temp_index = floorf(temp_index)
		if temp_index >= len(_comment_list.get_children()):
			temp_index = len(_comment_list.get_children())-1
		_comment_list.move_child(_doc_comment_item, temp_index)
	else:
		_doc_comment_item.get_child(0).global_position.y = _doc_comment_item.global_position.y
