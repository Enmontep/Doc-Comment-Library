@tool
extends TextureButton
## The code for the comment mover

## The parent node of all of the comments
var _comment_list: Node

## The index of the comment
var _comment_index: int

## The comment main node
@onready var _doc_comment_item: Control = $"../.."


## Called every frame the node processes
func _process(delta: float) -> void:
	# Gets the parent and index
	_comment_list = _doc_comment_item.get_parent()
	_comment_index = _doc_comment_item.get_index()
	
	# Lets you move the comments
	if button_pressed:
		# Forces the comment to be on top
		_doc_comment_item.z_index = 100
		
		# Gets the nodes
		var child = _doc_comment_item.get_child(0)
		var dock = _doc_comment_item.get_parent().get_parent().get_parent().get_parent()
		
		# Moves the comment to the mouse on the Y-axis
		child.position.y = _doc_comment_item.get_local_mouse_position().y
		
		# Gets the new index of the comment
		var temp_index = dock.global_position.y - child.global_position.y
		temp_index /= 100
		temp_index = -floorf(temp_index) - 2
		if temp_index >= len(_comment_list.get_children()):
			temp_index = len(_comment_list.get_children())-1
		elif temp_index < 0:
			temp_index = 0
		_comment_list.move_child(_doc_comment_item, temp_index)
	
	# Moves the comment to the index
	else:
		_doc_comment_item.z_index = 0
		_doc_comment_item.get_child(0).global_position.y = _doc_comment_item.global_position.y
