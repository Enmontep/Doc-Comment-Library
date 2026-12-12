@tool
extends TextEdit

@onready var item_name: Label = $"../ItemName"
@onready var comment: TextEdit = $"../Comment"
@onready var button: Button = $"../Button"


func _on_focus_exited() -> void:
	text = text.remove_char(len(text)-1)
	var container = get_parent().get_parent().get_parent()
	for child in container.get_children():
		if child is TextureButton:
			continue
		print(child.name)
		if child.name == text:
			return
	item_name.text = text+':'
	comment.visible = true
	button.visible = true
	item_name.visible = true
	visible = false
	get_parent().get_parent().name = text
	print(item_name.visible)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		release_focus()
