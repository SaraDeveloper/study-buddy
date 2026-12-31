extends RefCounted
## Presses real keys, gamepad buttons and mouse clicks in the running app.

const Phase := PomodoroSession.Phase

var _t: SceneTree


func _init(runner: SceneTree) -> void:
	_t = runner


func test_every_input_device() -> bool:
	var main: Main = (load("res://app/main.tscn") as PackedScene).instantiate()
	_t.root.add_child(main)
	var session := main.session
	_key(KEY_SPACE)
	_t.check(session.phase, Phase.STUDY, "Space starts")
	_key(KEY_SPACE)
	_t.check(session.is_paused, true, "Space pauses")
	_pad(JOY_BUTTON_START)
	_t.check(session.is_paused, false, "gamepad Start continues")
	_key(KEY_S)
	_t.check(session.phase, Phase.SHORT_BREAK, "S skips")
	_pad(JOY_BUTTON_X)
	_t.check(session.phase, Phase.WAITING, "gamepad X skips")
	_pad(JOY_BUTTON_A)
	_t.check(session.phase, Phase.STUDY, "gamepad A presses the focused Start button")
	main.open_settings()
	_key(KEY_S)
	_key(KEY_SPACE)
	_t.check([session.phase, session.is_paused], [Phase.STUDY, false], "settings block shortcuts")
	var stepper: NumberStepper = main.get_node("WindowView/SettingsPanel/%StudyStepper")
	_t.check(stepper.value, 25, "settings show the study length")
	(stepper.get_child(2) as Button).pressed.emit()
	_t.check(stepper.value, 30, "plus adds five minutes")
	main.queue_free()
	return true


func test_layout_has_big_enough_buttons() -> bool:
	for path: String in [
		"res://ui/window_view.tscn", "res://ui/corner_view.tscn", "res://ui/settings_panel.tscn",
	]:
		var view: Control = (load(path) as PackedScene).instantiate()
		_t.root.add_child(view)
		for button: Node in view.find_children("*", "BaseButton", true, false):
			var height := (button as Control).get_combined_minimum_size().y
			# The corner view is desktop-only, so its buttons may be smaller.
			var needed := 36.0 if view is CornerView else 48.0
			_t.check(height >= needed, true, "%s is big enough" % button.name)
		view.queue_free()
	return true


func test_corner_layout() -> bool:
	var view: CornerView = (load("res://ui/corner_view.tscn") as PackedScene).instantiate()
	_t.root.add_child(view)
	for size: float in [0.5, 1.0, 2.0]:
		for on_left: bool in [true, false]:
			var total := Rect2(Vector2.ZERO, view.arrange(size, on_left))
			var buttons: Rect2 = (view.get_node("%Buttons") as Control).get_rect()
			var spot := view.buddy_spot.get_rect()
			var label := "size %s left %s" % [size, on_left]
			_t.check(total.encloses(buttons) and total.encloses(spot), true, "fits: " + label)
			_t.check(buttons.intersects(spot), false, "no overlap: " + label)
			_t.check(buttons.position.x > spot.position.x, on_left, "button side: " + label)
			_t.check(view.buddy_spot.mirrored, not on_left, "faces the middle: " + label)
			var outline := view.get_click_outline(true)
			var inside := Geometry2D.is_point_in_polygon(buttons.get_center(), outline)
			_t.check(inside, true, "buttons clickable: " + label)
			inside = Geometry2D.is_point_in_polygon(buttons.get_center(), view.get_click_outline(false))
			_t.check(inside, false, "hidden buttons click-through: " + label)
			_t.check(Geometry2D.triangulate_polygon(outline).is_empty(), false, "valid outline: " + label)
	view.queue_free()
	return true


func test_runs_from_the_mouse_unless_alt_is_held() -> bool:
	var view: CornerView = (load("res://ui/corner_view.tscn") as PackedScene).instantiate()
	_t.root.add_child(view)
	view.arrange(1.0, false)
	view.set_active(true)
	var buttons: Control = view.get_node("%Buttons")
	var runs: Array[int] = [0]
	view.pointer_avoided.connect(func() -> void: runs[0] += 1)
	view.update_pointer(true, true, 5.0)
	_t.check([runs[0], buttons.visible], [0, true], "Alt: stays and shows buttons")
	view.update_pointer(true, false, 0.1)
	_t.check(runs[0], 0, "fades first")
	view.update_pointer(false, false, 0.1)
	view.update_pointer(true, false, 0.3)
	_t.check(runs[0], 0, "passing by quickly does not count")
	view.update_pointer(true, false, 0.3)
	_t.check([runs[0], buttons.visible], [1, false], "no Alt: runs away")
	var settings: Node = _t.root.get_node("AppSettings")
	settings.set("move_away", false)
	view.update_pointer(true, false, 5.0)
	_t.check([runs[0], buttons.visible], [1, true], "turned off: stays and shows buttons")
	settings.set("move_away", true)
	view.queue_free()
	return true


func _key(key: Key) -> void:
	for pressed: bool in [true, false]:
		var event := InputEventKey.new()
		event.device = InputEvent.DEVICE_ID_KEYBOARD
		event.keycode = key
		event.physical_keycode = key
		event.pressed = pressed
		_t.root.push_input(event)


func _pad(button: JoyButton) -> void:
	for pressed: bool in [true, false]:
		var event := InputEventJoypadButton.new()
		event.button_index = button
		event.pressed = pressed
		_t.root.push_input(event)
