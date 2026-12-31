extends RefCounted

const Phase := PomodoroSession.Phase

var _t: SceneTree
var _now: float = 1000.0
var _finished: int = 0


func _init(runner: SceneTree) -> void:
	_t = runner


func test_full_cycle_ends_in_long_break() -> bool:
	var s := _new_session()
	_t.check(s.get_remaining(), 1500.0, "waiting shows the study length")
	for i: int in 4:
		s.toggle(_now)
		_t.check(s.phase, Phase.STUDY, "study starts")
		_run(s, 25 * 60)
		_t.check(s.phase, Phase.LONG_BREAK if i == 3 else Phase.SHORT_BREAK, "break %d" % i)
		_run(s, (15 if i == 3 else 5) * 60)
		_t.check(s.phase, Phase.WAITING, "waits after break %d" % i)
	_t.check(_finished, 4, "four finished sessions")
	_t.check(s.sessions_in_cycle, 0, "cycle restarts")
	return true


func test_pause_keeps_time() -> bool:
	var s := _new_session()
	s.toggle(_now)
	_run(s, 60)
	s.toggle(_now)
	_t.check(s.is_paused, true, "paused")
	_now += 5000
	s.tick(_now)
	s.toggle(_now)
	_run(s, 10)
	_t.check(s.get_remaining(), 1430.0, "paused time is not counted")
	return true


func test_skip_does_not_count() -> bool:
	var s := _new_session()
	s.skip(_now)
	_t.check(s.phase, Phase.WAITING, "nothing to skip")
	s.toggle(_now)
	s.skip(_now)
	_t.check(s.phase, Phase.SHORT_BREAK, "skipped study goes to a break")
	_t.check([_finished, s.sessions_in_cycle], [0, 0], "skipped study is not counted")
	s.skip(_now)
	_t.check(s.phase, Phase.WAITING, "skipped break waits")
	return true


func test_sleep_pauses_study_but_not_breaks() -> bool:
	var s := _new_session()
	s.toggle(_now)
	_run(s, 100)
	_now += 3600
	s.tick(_now)
	_t.check([s.is_paused, s.get_remaining()], [true, 1400.0], "sleep pauses study")
	s.toggle(_now)
	s.skip(_now)
	_now += 3600
	s.tick(_now)
	_t.check(s.phase, Phase.WAITING, "a break runs out during sleep")
	return true


func test_clock_set_back() -> bool:
	var s := _new_session()
	s.toggle(_now)
	_now -= 500
	s.tick(_now)
	_run(s, 10)
	_t.check(s.get_remaining(), 1490.0, "clock set back is ignored")
	return true


func test_new_lengths_apply_to_next_phase() -> bool:
	var s := _new_session()
	s.toggle(_now)
	s.settings.study_minutes = 50
	s.settings.short_break_minutes = 10
	_t.check(s.get_remaining(), 1500.0, "running session keeps its length")
	s.skip(_now)
	_t.check(s.get_remaining(), 600.0, "next phase uses the new length")
	return true


func _new_session() -> PomodoroSession:
	_finished = 0
	var s := PomodoroSession.new(TimerSettings.new())
	s.phase_ended.connect(func(phase: PomodoroSession.Phase, completed: bool) -> void:
		if phase == Phase.STUDY and completed:
			_finished += 1)
	return s


func _run(s: PomodoroSession, seconds: int) -> void:
	for i: int in seconds:
		_now += 1.0
		s.tick(_now)
