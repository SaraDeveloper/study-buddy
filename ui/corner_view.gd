class_name CornerView
extends TimerView
## The small view in a corner of the screen. When the mouse comes near, the buddy fades and
## runs to another corner, unless Alt is held: then it stays and its buttons appear.
## With "move away" turned off it only fades, and the buttons appear without Alt.

signal pointer_avoided
signal click_area_changed(outline: PackedVector2Array)

const HIDE_AFTER := 2.5
const FADE_TIME := 0.2
## Time to fade, and to notice Alt, before running away.
const RUN_DELAY := 0.35
const HOVER_VISIBILITY := 0.25
const BUBBLE := Vector2(124, 52)
const BUTTONS := Vector2(80, 120)
const GAP := 6.0

var _is_faded: bool = false
var _alt_held: bool = false
var _is_dragging: bool = false
var _time_without_alt: float = 0.0
var _fade: Tween

@onready var _bubble: Control = $Bubble
@onready var _buttons: Control = %Buttons
@onready var _hide_timer: Timer = $HideTimer
@onready var _hover_timer: Timer = $HoverTimer


func _ready() -> void:
	super()
	_hide_timer.timeout.connect(_on_hide_timeout)
	_hover_timer.timeout.connect(_check_hover)
	buddy_spot.tapped.connect(show_buttons)


## Mouse events carry the state of Alt even while another app has the keyboard.
func _input(event: InputEvent) -> void:
	if not visible:
		return
	var mouse := event as InputEventMouse
	if mouse != null:
		_alt_held = mouse.alt_pressed
		_is_dragging = mouse.button_mask & MOUSE_BUTTON_MASK_LEFT != 0
	elif event is InputEventKey and (event as InputEventKey).keycode == KEY_ALT:
		_alt_held = event.is_pressed()


func _unhandled_input(event: InputEvent) -> void:
	if not visible or _buttons.visible:
		return
	for action: StringName in [&"ui_focus_next", &"ui_accept", &"ui_left", &"ui_right", &"ui_down"]:
		if event.is_action_pressed(action):
			show_buttons()
			_toggle_button.grab_focus()
			get_viewport().set_input_as_handled()
			return


func set_active(active: bool) -> void:
	super(active)
	if active:
		_is_faded = false
		_alt_held = false
		_apply_visibility(0.0)
		_buttons.hide()


## Places everything for a buddy size (1.0 is normal) and returns the size of the view.
## The buddy sits at the screen edge and faces the middle, with the buttons in front of it.
func arrange(buddy_scale: float, corner_on_left: bool) -> Vector2i:
	var buttons_on_left := not corner_on_left
	var buddy_size := (Buddy.BOUNDS * buddy_scale).max(Vector2(BUBBLE.x, 0.0))
	var left := BUTTONS.x + GAP if buttons_on_left else 0.0
	var total := Vector2(buddy_size.x + GAP + BUTTONS.x, BUBBLE.y + buddy_size.y).ceil()
	_bubble.position = Vector2(left + (buddy_size.x - BUBBLE.x) / 2.0, 0.0)
	_bubble.size = BUBBLE
	buddy_spot.position = Vector2(left, BUBBLE.y)
	buddy_spot.size = buddy_size
	buddy_spot.mirrored = not corner_on_left
	_buttons.position = Vector2(0.0 if buttons_on_left else total.x - BUTTONS.x, total.y - BUTTONS.y)
	_buttons.size = BUTTONS
	_update_click_area()
	return Vector2i(total)


func show_buttons() -> void:
	_buttons.show()
	_hide_timer.start(HIDE_AFTER)
	_update_click_area()


## Everything outside this outline is click-through (and, on Windows, not drawn).
func get_click_outline(with_buttons: bool) -> PackedVector2Array:
	var spot := buddy_spot.get_rect()
	var bubble := _bubble.get_rect()
	var center := spot.get_center().x
	var fit := minf(spot.size.x / Buddy.BOUNDS.x, spot.size.y / Buddy.BOUNDS.y)
	# The book in front of the buddy reaches further than the tail behind it.
	var left := center - Buddy.BOUNDS.x * (0.5 if buddy_spot.mirrored else 0.36) * fit
	var right := center + Buddy.BOUNDS.x * (0.36 if buddy_spot.mirrored else 0.5) * fit
	var bottom := spot.end.y
	var outline: PackedVector2Array = [
		bubble.position, Vector2(bubble.end.x, 0.0), bubble.end, Vector2(right, bubble.end.y),
	]
	var buttons := _buttons.get_rect()
	if with_buttons and buttons.position.x > center:
		outline.append_array([
			Vector2(right, buttons.position.y), Vector2(buttons.end.x, buttons.position.y),
			Vector2(buttons.end.x, bottom),
		])
	else:
		outline.append(Vector2(right, bottom))
	if with_buttons and buttons.position.x < center:
		outline.append_array([
			Vector2(0.0, bottom), Vector2(0.0, buttons.position.y),
			Vector2(left, buttons.position.y),
		])
	else:
		outline.append(Vector2(left, bottom))
	outline.append_array([Vector2(left, bubble.end.y), Vector2(bubble.position.x, bubble.end.y)])
	return outline


## Called several times per second with where the pointer is.
func update_pointer(over: bool, alt_held: bool, seconds: float) -> void:
	var stays := alt_held or not AppSettings.move_away
	if over and stays:
		show_buttons()
	_time_without_alt = _time_without_alt + seconds if over and not stays else 0.0
	var faded := over and not alt_held
	if faded != _is_faded:
		_is_faded = faded
		_apply_visibility(FADE_TIME)
	if _time_without_alt >= RUN_DELAY:
		_time_without_alt = 0.0
		_buttons.hide()
		pointer_avoided.emit()


func _apply_visibility(seconds: float) -> void:
	var target := AppSettings.buddy_visibility / 100.0
	if _is_faded:
		target = minf(target, HOVER_VISIBILITY)
	if _fade != null:
		_fade.kill()
	_fade = create_tween().set_parallel()
	_fade.tween_property(buddy_spot, ^"buddy_alpha", target, seconds)
	_fade.tween_property(_bubble, ^"modulate:a", target, seconds)


func _update_click_area() -> void:
	click_area_changed.emit(get_click_outline(_buttons.visible))


## Asks the system for the pointer, because the window gets no mouse events while the
## pointer is over its click-through parts.
func _get_pointer() -> Vector2:
	var window := get_window()
	var factor := Vector2(window.size) / get_viewport_rect().size
	return Vector2(DisplayServer.mouse_get_position() - window.position) / factor


func _check_hover() -> void:
	if _is_dragging:
		return
	var with_buttons := _buttons.visible and AppSettings.move_away
	var over := Geometry2D.is_point_in_polygon(_get_pointer(), get_click_outline(with_buttons))
	update_pointer(over, _alt_held, _hover_timer.wait_time)


func _on_hide_timeout() -> void:
	if get_viewport_rect().has_point(_get_pointer()):
		_hide_timer.start(HIDE_AFTER)
		return
	_buttons.hide()
	_update_click_area()
