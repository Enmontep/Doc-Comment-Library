@tool
extends Button

@onready var comment: TextEdit = $"../Comment"

func _on_pressed() -> void:
	DisplayServer.clipboard_set('## '+comment.text)
