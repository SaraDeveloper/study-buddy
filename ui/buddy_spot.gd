class_name BuddySpot
extends Control
## The place in a view where the buddy stands. Notices taps and, in the corner, drags
## that move the whole window. Touch works too: Godot turns it into mouse events.

signal tapped
signal dropped

const DRAG_START := 8.0

@export var moves_window: bool = false

## The art faces right; mirrored, the buddy faces left.
var mirrored: bool = false:
	set(value):
		mirrored = value
		_place_buddy()

var buddy_alpha: float = 1.0:
	set(value):
		buddy_alpha = value
		if _buddy != null and _buddy.get_parent() == self:
			_buddy.set_alpha(value)

var _buddy: Buddy
var _pressed: bool = false
var _dragging: bool = false
var _grab_mouse: Vector2i
var _grab_window: Vector2i


func _ready() -> void:
	resized.connect(_place_buddy)


func host(buddy: Buddy) -> void:
	_buddy = buddy
	buddy.reparent(self, false)
	buddy.set_alpha(buddy_alpha)
	_place_buddy()


func _gui_input(event: InputEvent) -> void:
	var button := event as InputEventMouseButton
	if button != null and button.button_index == MOUSE_BUTTON_LEFT:
		accept_event()
		if button.pressed:
			_pressed = true
			_dragging = false
			_grab_mouse = DisplayServer.mouse_get_position()
			_grab_window = get_window().position
		elif _pressed:
			_pressed = false
			if _dragging:
				dropped.emit()
			else:
				tapped.emit()
	elif event is InputEventMouseMotion and _pressed and moves_window:
		var moved := DisplayServer.mouse_get_position() - _grab_mouse
		if _dragging or moved.length() > DRAG_START:
			_dragging = true
			get_window().position = _grab_window + moved


func _place_buddy() -> void:
	if _buddy == null or _buddy.get_parent() != self:
		return
	var fit := minf(size.x / Buddy.BOUNDS.x, size.y / Buddy.BOUNDS.y)
	fit = minf(fit, 2.0)
	_buddy.scale = Vector2(-fit if mirrored else fit, fit)
	_buddy.position = Vector2(size.x / 2.0, size.y - Buddy.FEET_ROOM * _buddy.scale.y)
