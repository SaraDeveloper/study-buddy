class_name TimerView
extends Control
## What the window view and the corner view share.

signal toggle_pressed
signal skip_pressed
signal switch_pressed

@onready var buddy_spot: BuddySpot = %BuddySpot
@onready var _time_label: Label = %TimeLabel
@onready var _toggle_button: Button = %ToggleButton
@onready var _skip_button: Button = %SkipButton
@onready var _switch_button: Button = %SwitchButton


func _ready() -> void:
	_toggle_button.pressed.connect(toggle_pressed.emit)
	_skip_button.pressed.connect(skip_pressed.emit)
	_switch_button.pressed.connect(switch_pressed.emit)


func set_active(active: bool) -> void:
	visible = active
	process_mode = Node.PROCESS_MODE_INHERIT if active else Node.PROCESS_MODE_DISABLED


func show_time(seconds: float) -> void:
	var whole := ceili(seconds)
	@warning_ignore("integer_division")
	_time_label.text = "%02d:%02d" % [whole / 60, whole % 60]


func show_session(session: PomodoroSession) -> void:
	show_time(session.get_remaining())
	_skip_button.disabled = session.phase == PomodoroSession.Phase.WAITING
	if session.phase == PomodoroSession.Phase.WAITING:
		_toggle_button.text = "BUTTON_START"
	elif session.is_paused:
		_toggle_button.text = "BUTTON_CONTINUE"
	else:
		_toggle_button.text = "BUTTON_PAUSE"
