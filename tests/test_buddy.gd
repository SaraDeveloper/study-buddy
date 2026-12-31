extends RefCounted

var _t: SceneTree


func _init(runner: SceneTree) -> void:
	_t = runner


func test_poses_follow_state() -> bool:
	var buddy: Buddy = (load("res://buddy/buddy.tscn") as PackedScene).instantiate()
	_t.root.add_child(buddy)
	_t.check(buddy.get_animation(), &"sit", "sits while waiting")
	buddy.set_state(Buddy.State.STUDYING)
	_t.check(buddy.get_animation(), &"study", "studies")
	_t.check((buddy.get_node(^"Rig/Book") as Node2D).visible, true, "holds a book")
	buddy.set_state(Buddy.State.BREAK)
	var first := buddy.get_animation()
	buddy.react_to_tap()
	var both := [first, buddy.get_animation()]
	both.sort()
	_t.check(both.has(&"nap") and both.has(&"relax"), true, "a tap switches the activity")
	_t.check((buddy.get_node(^"Rig/Book") as Node2D).visible, false, "puts the book away")
	buddy.set_state(Buddy.State.PAUSED)
	_t.check(buddy.get_animation(), &"sit", "sits while paused")
	buddy.queue_free()
	return true
