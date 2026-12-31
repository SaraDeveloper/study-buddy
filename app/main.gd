class_name Main
extends Control
## Connects the timer, the buddy and the two views.

const TICK_SECONDS := 0.2

var session: PomodoroSession
## Where the buddy is now. Running from the mouse does not change the chosen corner.
var _corner: AppSettings.ScreenCorner

@onready var buddy: Buddy = $Buddy
@onready var _window_view: WindowView = $WindowView
@onready var _corner_view: CornerView = $CornerView
@onready var _window_modes: WindowModes = $WindowModes
@onready var _chime: Chime = $Chime


func _ready() -> void:
	session = PomodoroSession.new(AppSettings.timer)
	session.sleep_gap *= DemoRun.get_speed()
	session.phase_changed.connect(_refresh)
	session.paused_changed.connect(_refresh)
	session.phase_ended.connect(_on_phase_ended)
	AppSettings.changed.connect(_on_settings_changed)
	_corner = AppSettings.corner
	for view: TimerView in [_window_view, _corner_view]:
		view.toggle_pressed.connect(toggle_timer)
		view.skip_pressed.connect(skip_phase)
		view.switch_pressed.connect(switch_view)
		view.buddy_spot.tapped.connect(buddy.react_to_tap)
	_window_view.set_corner_available(WindowModes.can_use_corner())
	_corner_view.click_area_changed.connect(_window_modes.set_click_area)
	_corner_view.pointer_avoided.connect(_on_pointer_avoided)
	_corner_view.buddy_spot.dropped.connect(_on_buddy_dropped)

	var ticker := Timer.new()
	ticker.wait_time = TICK_SECONDS
	ticker.autostart = true
	ticker.timeout.connect(_on_tick)
	add_child(ticker)

	_show_view(
		AppSettings.start_in_corner and WindowModes.can_use_corner() and not DemoRun.is_requested()
	)
	if DemoRun.is_requested():
		add_child(DemoRun.new(self))


func _unhandled_input(event: InputEvent) -> void:
	if _window_view.is_settings_open():
		return
	if event.is_action_pressed(&"timer_toggle"):
		toggle_timer()
	elif event.is_action_pressed(&"timer_skip"):
		skip_phase()
	elif event.is_action_pressed(&"switch_view"):
		switch_view()
	else:
		return
	get_viewport().set_input_as_handled()


func toggle_timer() -> void:
	session.toggle(_get_time())


func skip_phase() -> void:
	session.skip(_get_time())


func switch_view() -> void:
	if WindowModes.can_use_corner():
		_show_view(not _window_modes.in_corner)


func open_settings() -> void:
	_window_view.open_settings()


func close_settings() -> void:
	_window_view.close_settings()


func _show_view(corner: bool) -> void:
	_window_view.set_active(not corner)
	_corner_view.set_active(corner)
	if corner:
		_place_in_corner()
	else:
		_window_modes.show_window()
	_get_view().buddy_spot.host(buddy)
	_refresh()


## The buttons change sides with the corner, so the view is arranged again every time.
func _place_in_corner() -> void:
	var view_size := _corner_view.arrange(
		AppSettings.buddy_size / 100.0, AppSettings.is_on_left(_corner)
	)
	_window_modes.show_corner(_corner, view_size)


func _get_view() -> TimerView:
	return _corner_view if _corner_view.visible else _window_view


func _get_time() -> float:
	return Time.get_unix_time_from_system() * DemoRun.get_speed()


func _on_tick() -> void:
	session.tick(_get_time())
	_get_view().show_time(session.get_remaining())


func _refresh() -> void:
	buddy.set_state(_get_buddy_state())
	_get_view().show_session(session)


func _get_buddy_state() -> Buddy.State:
	if session.is_paused:
		return Buddy.State.PAUSED
	if session.is_break():
		return Buddy.State.BREAK
	if session.phase == PomodoroSession.Phase.STUDY:
		return Buddy.State.STUDYING
	return Buddy.State.WAITING


func _on_phase_ended(phase: PomodoroSession.Phase, completed: bool) -> void:
	if not completed:
		return
	var was_study := phase == PomodoroSession.Phase.STUDY
	if was_study:
		StudyLog.add_session(AppSettings.timer.study_minutes)
		_refresh()
	if AppSettings.sound_on:
		_chime.ring(was_study)


func _on_buddy_dropped() -> void:
	AppSettings.corner = _window_modes.get_nearest_corner() as AppSettings.ScreenCorner
	AppSettings.save()
	_place_in_corner()


## Runs along the bottom (or top) edge to the corner on the other side.
func _on_pointer_avoided() -> void:
	var on_left := AppSettings.is_on_left(_corner)
	_corner = (_corner + (1 if on_left else -1)) as AppSettings.ScreenCorner
	_place_in_corner()


func _on_settings_changed() -> void:
	_corner = AppSettings.corner
	_refresh()
