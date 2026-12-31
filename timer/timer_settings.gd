class_name TimerSettings
extends Resource
## Lengths of the timer phases, in minutes.

@export_range(1, 120) var study_minutes: int = 25
@export_range(1, 60) var short_break_minutes: int = 5
@export_range(1, 60) var long_break_minutes: int = 15
@export_range(1, 12) var sessions_before_long_break: int = 4
