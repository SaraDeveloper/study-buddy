class_name WindowView
extends TimerView
## The normal window: big timer, today's sessions and settings.

const PHASE_TEXT: Dictionary[PomodoroSession.Phase, String] = {
	PomodoroSession.Phase.WAITING: "PHASE_WAITING",
	PomodoroSession.Phase.STUDY: "PHASE_STUDY",
	PomodoroSession.Phase.SHORT_BREAK: "PHASE_SHORT_BREAK",
	PomodoroSession.Phase.LONG_BREAK: "PHASE_LONG_BREAK",
}

@onready var _phase_label: Label = %PhaseLabel
@onready var _today_label: Label = %TodayLabel
@onready var _dots: SessionDots = %SessionDots
@onready var _settings_button: Button = %SettingsButton
@onready var _settings: SettingsPanel = %SettingsPanel
@onready var _content: Control = %Content


func _ready() -> void:
	super()
	_settings_button.pressed.connect(open_settings)
	_settings.closed.connect(_on_settings_closed)


func set_active(active: bool) -> void:
	super(active)
	if active:
		_toggle_button.grab_focus(true)


func set_corner_available(available: bool) -> void:
	_switch_button.visible = available
	_settings.set_corner_available(available)


func is_settings_open() -> bool:
	return visible and _settings.visible


func open_settings() -> void:
	_content.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	_settings.open()


func close_settings() -> void:
	_settings.close()


func show_session(session: PomodoroSession) -> void:
	super(session)
	_phase_label.text = "PHASE_PAUSED" if session.is_paused else PHASE_TEXT[session.phase]
	_today_label.text = tr("TODAY_COUNT") % StudyLog.get_sessions_today()
	_dots.show_progress(session.sessions_in_cycle, session.settings.sessions_before_long_break)


func _on_settings_closed() -> void:
	_content.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_INHERITED
	_settings_button.grab_focus(true)
