
@tool
extends TextEdit


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		release_focus()


func _is_pos_in(checkpos: Vector2):
	var gr=get_global_rect()
	return (
			checkpos.x>=gr.position.x and checkpos.y>=gr.position.y
			and checkpos.x<gr.end.x and checkpos.y<gr.end.y
	)
