@tool
extends EditorPlugin

signal dock_closed
signal dock_opened

var comment_file_path = 'addons/DocCommentDatabase/doc_comments.cfg'
var dock: EditorDock
var vis: bool = true
var vis_flip: bool = false
var data: Dictionary[String, String] = {}
var doc_comment_nodes

func _ready() -> void:
	dock_closed.connect(_dock_closed)
	dock_opened.connect(_dock_opened)
	var file = ConfigFile.new()
	var file_exist = file.load(comment_file_path)
	if file_exist != OK:
		return
	var keys = file.get_section_keys('Comments')
	for key in keys:
		data.set(key, file.get_value('Comments',key))
	print(data)


func _process(delta: float) -> void:
	if vis != dock.visible:
		if vis_flip:
			if dock.visible:
				dock_opened.emit()
			else:
				dock_closed.emit()
		vis = dock.visible
		vis_flip = true
	doc_comment_nodes = dock.get_child(0).get_child(0).get_children()
	if doc_comment_nodes == []:
		return
	doc_comment_nodes.remove_at(len(doc_comment_nodes)-1)
	for node in doc_comment_nodes:
		if node is Control:
			var comment_name = node.get_child(0).get_child(1)
			if comment_name.visible:
				continue
			var comment = node.get_child(0).get_child(3)
			if comment is TextEdit:
				data.set(comment_name.text, comment.text)


func _enter_tree():
	# Initialization of the plugin goes here.
	# Load the dock scene and instantiate it.
	var dock_scene = preload("uid://cck4rvkbmiu8u").instantiate()

	# Create the dock and add the loaded scene to it.
	dock = EditorDock.new()
	dock.add_child(dock_scene)

	dock.title = "Doc Comments"

	# Note that LEFT_UL means the left of the editor, upper-left dock.
	dock.default_slot = EditorDock.DOCK_SLOT_LEFT_UL

	# Allow the dock to be on the left or right of the editor, and to be made floating.
	dock.available_layouts = EditorDock.DOCK_LAYOUT_VERTICAL | EditorDock.DOCK_LAYOUT_FLOATING
	
	add_dock(dock)


func _exit_tree():
	# Clean-up of the plugin goes here.
	# Remove the dock.
	remove_dock(dock)
	# Erase the control from the memory.
	dock.queue_free()


func _dock_opened():
	print("open")
	var file = ConfigFile.new()
	var file_exist = file.load(comment_file_path)
	if file_exist != OK:
		return
	var keys = file.get_section_keys('Comments')
	data = {}
	for key in keys:
		data.set(key, file.get_value('Comments',key))
	if doc_comment_nodes != [] or data == {}:
		return
	var comment_scene: PackedScene = load('uid://c7x2t52a18wqr')
	for key in data:
		var new_comment = comment_scene.instantiate()
		new_comment.name = key
		var comment_nodes = new_comment.get_child(0)
		comment_nodes.get_child(2).text = key+':'
		comment_nodes.get_child(3).text = data.get(key)
		comment_nodes.get_child(1).visible = false
		comment_nodes.get_child(2).visible = true
		comment_nodes.get_child(3).visible = true
		comment_nodes.get_child(4).visible = true
		dock.get_child(0).get_child(0).get_child(0).add_child(new_comment)

func _dock_closed():
	print("closed")
	var comment_container = dock.get_child(0).get_child(0).get_child(0)
	data = {}
	for comment_node in comment_container.get_children():
		var comment_nodes = comment_node.get_child(0)
		data.set(comment_nodes.get_child(2).text, comment_nodes.get_child(3).text)
	var file = ConfigFile.new()
	for key in data:
		file.set_value('Comments', key, data.get(key))
	file = file.save(comment_file_path)
