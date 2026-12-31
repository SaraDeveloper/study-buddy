class_name PomodoroSession
extends RefCounted
## The study timer. Pure logic: the caller passes in the current time in seconds, so tests
## can fast-forward. Call tick() a few times per second while the timer runs.

signal phase_changed
signal paused_changed
## `completed` is false when the phase was skipped.
signal phase_ended(phase: Phase, completed: bool)

enum Phase { WAITING, STUDY, SHORT_BREAK, LONG_BREAK }

## A bigger gap between two ticks means the computer slept.
var sleep_gap: float = 60.0
var settings: TimerSettings
var phase: Phase = Phase.WAITING
var is_paused: bool = false
## Finished study sessions since the last long break.
var sessions_in_cycle: int = 0

var _remaining: float = 0.0
var _last_time: float = 0.0


func _init(timer_settings: TimerSettings) -> void:
	settings = timer_settings


func is_break() -> bool:
	return phase == Phase.SHORT_BREAK or phase == Phase.LONG_BREAK


func is_running() -> bool:
	return phase != Phase.WAITING and not is_paused


func get_remaining() -> float:
	return _length_of(Phase.STUDY) if phase == Phase.WAITING else _remaining


## The one main button: start, pause or continue.
func toggle(now: float) -> void:
	if phase == Phase.WAITING:
		_enter(Phase.STUDY, now)
		return
	tick(now)
	if phase == Phase.WAITING:
		return  # That tick ended the break.
	_last_time = now
	is_paused = not is_paused
	paused_changed.emit()


## Skipping a study session goes to a short break and does not count as finished.
func skip(now: float) -> void:
	match phase:
		Phase.WAITING:
			return
		Phase.STUDY:
			_end_phase(false, Phase.SHORT_BREAK, now)
		_:
			_end_phase(false, Phase.WAITING, now)


func tick(now: float) -> void:
	if not is_running():
		return
	var passed := now - _last_time
	_last_time = now
	if passed <= 0.0:
		return  # The clock was set back.
	if passed > sleep_gap and phase == Phase.STUDY:
		is_paused = true
		paused_changed.emit()
		return
	_remaining -= passed
	if _remaining > 0.0:
		return
	if phase == Phase.STUDY:
		sessions_in_cycle += 1
		var is_long := sessions_in_cycle >= settings.sessions_before_long_break
		_end_phase(true, Phase.LONG_BREAK if is_long else Phase.SHORT_BREAK, now)
	else:
		_end_phase(true, Phase.WAITING, now)


func _end_phase(completed: bool, next: Phase, now: float) -> void:
	var ended := phase
	if ended == Phase.LONG_BREAK:
		sessions_in_cycle = 0
	_enter(next, now)
	phase_ended.emit(ended, completed)


func _enter(next: Phase, now: float) -> void:
	phase = next
	is_paused = false
	_last_time = now
	_remaining = _length_of(next)
	phase_changed.emit()


func _length_of(which: Phase) -> float:
	match which:
		Phase.STUDY:
			return settings.study_minutes * 60.0
		Phase.SHORT_BREAK:
			return settings.short_break_minutes * 60.0
		Phase.LONG_BREAK:
			return settings.long_break_minutes * 60.0
	return 0.0
