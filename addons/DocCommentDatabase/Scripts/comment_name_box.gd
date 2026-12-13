@tool
extends TextEdit
## The code for the text input for the comment's name

## The item name lable
@onready var _item_name: Label = $"../ItemName"

## The comment entry box
@onready var _comment: TextEdit = $"../Comment"

## The copy button
@onready var _button: Button = $"../Button"

## The move button
@onready var _move_button: TextureButton = $"../MoveButton"


## Called when the [Control] loses the focus
func _on_focus_exited() -> void:
	# Removes the enter
	text = text.remove_char(len(text)-1)
	
	# Checks if the name exist
	var container = get_parent().get_parent().get_parent()
	for child in container.get_children():
		if child is TextureButton:
			continue
		if child.name == text:
			return
	
	# Makes the comment if you can
	_item_name.text = text+':'
	_comment.visible = true
	_button.visible = true
	_item_name.visible = true
	_move_button.visible = true
	visible = false
	get_parent().get_parent().name = text


## Called whenever the player inputs something
func _input(event: InputEvent) -> void:
	# Tries to make the comment if you press enter
	if event is InputEventKey:
		if event.physical_keycode == KEY_ENTER:
			release_focus()
