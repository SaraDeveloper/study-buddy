class_name DemoRun
extends Node
## Developer check, nothing is saved: runs one full cycle by itself and quits.
## godot --path . -- --shots=C:/some/folder

const DEFAULT_SPEED := 180.0

var _main: Main
var _folder: String = _get_option("shots")
var _shot: int = 0


static func is_requested() -> bool:
	return get_speed() != 1.0 or _get_option("shots") != ""


static func get_speed() -> float:
	var text := _get_option("speed")
	if text.is_valid_float():
		return maxf(text.to_float(), 1.0)
	return DEFAULT_SPEED if _get_option("shots") != "" else 1.0


func _init(main: Main) -> void:
	_main = main


func _ready() -> void:
	if _folder == "":
		return
	DirAccess.make_dir_recursive_absolute(_folder)
	var session := _main.session
	await _take("window_waiting")
	_main.open_settings()
	await _take("window_settings")
	_main.close_settings()
	for i: int in 4:
		_main.toggle_timer()
		await _take("study_%d" % (i + 1))
		if i == 0:
			_main.toggle_timer()
			await _take("paused")
			_main.toggle_timer()
			_main.switch_view()
			await _take("corner_study")
		while session.phase == PomodoroSession.Phase.STUDY:
			await session.phase_changed
		await _take("break_%d_a" % (i + 1))
		_main.buddy.react_to_tap()
		await _take("break_%d_b" % (i + 1))
		while session.phase != PomodoroSession.Phase.WAITING:
			await session.phase_changed
		if i == 1:
			_main.switch_view()
	await _take("cycle_done")
	print("Demo done: %d sessions, %d pictures" % [StudyLog.get_sessions_today(), _shot])
	get_tree().quit()


func _take(label: String) -> void:
	await get_tree().create_timer(0.7).timeout
	await RenderingServer.frame_post_draw
	_shot += 1
	var path := _folder.path_join("%02d_%s.png" % [_shot, label])
	var error := get_viewport().get_texture().get_image().save_png(path)
	if error != OK:
		push_error("Could not save %s" % path)
	print("%s phase=%d left=%d animation=%s window=%s at %s" % [
		label, _main.session.phase, _main.session.get_remaining(), _main.buddy.get_animation(),
		get_window().size, get_window().position,
	])


static func _get_option(option: String) -> String:
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--%s=" % option):
			return argument.get_slice("=", 1)
	return ""
