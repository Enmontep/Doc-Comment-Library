@tool
extends Control
## The code for the scroll buffer


## Called every frame the node processes
func _process(delta: float) -> void:
	move_to_front()
