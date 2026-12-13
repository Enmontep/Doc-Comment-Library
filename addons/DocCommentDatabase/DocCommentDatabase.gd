@tool
extends EditorPlugin
## The code for the plugin dock

## The path of the comment config file
var _comment_file_path = 'addons/DocCommentDatabase/doc_comments.cfg'

## The dock node
var _dock: EditorDock

## The data of the comments
var _data: Dictionary[String, String] = {}

## A list of all of the comment nodes
var _doc_comment_nodes = []

## The flip for the comment list creation
var _list_flip = true


## Called when the node first enters the scene tree
func _enter_tree():
	# Creates the dock
	var dock_scene = preload("uid://cck4rvkbmiu8u").instantiate()
	_dock = EditorDock.new()
	_dock.add_child(dock_scene)
	_dock.title = "Doc Comments"
	
	# Sets the dock's default stuff
	_dock.default_slot = EditorDock.DOCK_SLOT_BOTTOM
	_dock.available_layouts = EditorDock.DOCK_SLOT_BOTTOM_L | EditorDock.DOCK_SLOT_BOTTOM_R
	
	# Adds the dock to the scene
	add_dock(_dock)
	_dock.make_visible()

## Called after all of the node enter the tree
func _make_comment_list() -> void:
	# Gets the file if it exists
	var file = ConfigFile.new()
	var file_exist = file.load(_comment_file_path)
	if file_exist != OK:
		return
	
	# Puts the file's data into the data dictionary
	var keys = file.get_section_keys('Comments')
	for key in keys:
		_data.set(key, file.get_value('Comments',key))
	
	# Adds all of the comments to the dock
	var comment_scene: PackedScene = load('uid://c7x2t52a18wqr')
	for key in _data:
		var new_comment = comment_scene.instantiate()
		new_comment.name = key
		var comment_nodes = new_comment.get_child(0)
		comment_nodes.get_child(2).text = key+':'
		comment_nodes.get_child(3).text = _data.get(key)
		comment_nodes.get_child(1).visible = false
		comment_nodes.get_child(2).visible = true
		comment_nodes.get_child(3).visible = true
		comment_nodes.get_child(4).visible = true
		comment_nodes.get_child(5).visible = true
		_dock.get_child(0).get_child(0).get_child(0).add_child(new_comment)


## Called every frame the node processes
func _process(delta: float) -> void:
	# Makes the comments
	if _list_flip:
		_make_comment_list()
		_list_flip = false
	
	# Updates the data
	_data = {}
	_doc_comment_nodes = _dock.get_child(0).get_child(0).get_child(0).get_children()
	if _doc_comment_nodes == []:
		return
	_doc_comment_nodes.remove_at(len(_doc_comment_nodes)-1)
	for node in _doc_comment_nodes:
		if node is Control:
			var comment_name = node.name
			var comment = node.get_child(0).get_child(3)
			if comment is TextEdit:
				_data.set(comment_name, comment.text)

	# Updates the config file
	var file = ConfigFile.new()
	for key in _data:
		file.set_value('Comments', key, _data.get(key))
	file = file.save(_comment_file_path)


## Called when the node exits the tree
func _exit_tree():
	remove_dock(_dock)
	_dock.queue_free()
