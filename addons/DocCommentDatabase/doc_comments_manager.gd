@tool
extends Node

signal dock_closed
signal dock_opened

var dock: EditorDock
var vis=false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if vis != dock.visible:
		if dock.visible:
			dock_opened.emit()
		else:
			dock_closed.emit()
		vis = dock.visible


func _dock_opened():
	print('opened')


func _dock_closed():
	print('closed')
