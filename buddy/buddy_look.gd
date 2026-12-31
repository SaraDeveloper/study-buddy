class_name BuddyLook
extends Resource
## All pieces of one buddy at one age. The heads share one size and joint, so that
## changing the expression does not move the head.

enum Face { HAPPY, FOCUSED, GRUMPY, SLEEPY }

@export var body: BuddyPiece
@export var tail: BuddyPiece
@export var book: BuddyPiece
## Soft shadow of the head on the chest, measured like a piece's position.
@export var chin_shadow: Rect2
@export_group("Heads")
@export var head_happy: BuddyPiece
@export var head_focused: BuddyPiece
@export var head_grumpy: BuddyPiece
@export var head_sleepy: BuddyPiece


func get_head(face: Face) -> BuddyPiece:
	match face:
		Face.FOCUSED:
			return head_focused
		Face.GRUMPY:
			return head_grumpy
		Face.SLEEPY:
			return head_sleepy
	return head_happy
