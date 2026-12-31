class_name BuddyPiece
extends Resource
## One paper-puppet piece: its picture, how big it is and where it is attached.

@export var texture: Texture2D
## Width on the puppet. The height follows from the picture, so art can be any resolution.
@export var width: float = 50.0
## The joint, as a fraction of the picture (0,0 = top left, 1,1 = bottom right).
@export var pivot: Vector2 = Vector2(0.5, 0.5)
## Where the joint sits, measured from the buddy's origin on the floor.
@export var position: Vector2 = Vector2.ZERO
## Ignore see-through margins around the drawing.
@export var crop: bool = true
