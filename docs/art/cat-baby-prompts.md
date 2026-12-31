# Kitten: picture prompts for ChatGPT

Look: a natural striped ginger kitten sitting in a three-quarter view, like the example
picture you chose. The game moves separate pieces, so you need 10 small pictures.

## How to use this

1. Do everything in **one ChatGPT chat**, in order, so the kitten stays the same.
2. For prompt 1, **attach the example picture you like** (the striped sitting cat).
3. Ask for changes until you love the kitten. Save it as `reference.png`.
4. **Attach `reference.png` with every later prompt**, not the example picture.

## Prompt 1: the reference kitten

```
Use the attached picture as a guide for the style, the pose and the kind of cat. Design a
new, original kitten in that style. Do not copy the drawing exactly: give it its own
stripe pattern and face.

Cat: a young orange tabby kitten with natural cat anatomy, not a mascot or a teddy bear.
Slim body, slightly large head, slightly large eyes, soft pointed ears. Cute, but it must
also appeal to 17-year-olds.

Pose: sitting on the floor in a three-quarter view, chest turned slightly to the right,
front legs straight down with the paws together. The head is gently tilted and looks at
the viewer. The tail curls around on the floor to the left and is fully visible.

Face: big round amber eyes with large black pupils and a small white highlight, small
coral pink nose, gentle closed smile, thin cream whiskers.

Coat: warm orange fur (#F0862B) with bold, tapered dark orange tabby stripes (#C2500F) on
the forehead, cheeks, back, legs and tail. Cream (#F8E9D6) muzzle, chest, paws and tail
tip. Small pointed fur tufts on the cheeks and chest and where orange meets cream. Pink
inner ears.

Style: clean, modern flat vector illustration. Crisp shapes, NO black or brown outline
around the cat. Only a few simple flat shadow shapes, such as under the chin. No gradients,
no texture, no realistic fur.

One kitten only, whole body visible, centred, with empty space around it. No collar, no
clothes, no floor, no shadow on the ground. Transparent background. No text. Square image.
```

## Prompt 2: happy head

```
Using the attached kitten as the exact reference, draw ONLY its head, with the same tilt,
angle, face, stripes, whiskers and colours. Keep the gentle smile and open eyes.
Remove the body, chest and neck completely. Finish the lower edge of the head with cheek
and chin fur, as one complete closed shape.
Same flat vector style, no outline. Centred, large, transparent background, no text.
Square image.
```

Save it as `head_happy.png`. **Attach it for prompts 3 to 5.**

## Prompts 3 to 5: the other heads

Send this three times, changing only the last line.

```
Edit the attached kitten head. Change ONLY the expression. Keep the head shape, size,
position, tilt, ears, stripes, whiskers and colours exactly the same.
Transparent background, no text. Square image.
New expression: FOCUSED. The eyes look down, as if reading a book on the floor. Upper
eyelids half lowered, calm and interested, small relaxed mouth. Not angry or bored.
```

Last part for the other two:

- **Sleepy:** `New expression: SLEEPY. Eyes closed as two soft downward curves, peaceful tiny smile.`
- **Grumpy:** `New expression: GRUMPY. Ears turned slightly outwards, eyes narrowed under lowered brows, small pout. Funny, not scary.`

## Prompt 6: sitting body

```
Using the attached kitten as the exact reference, draw ONLY its sitting body: chest, back,
front legs, hind leg and all paws, in the same pose and angle. No head and no tail.
Where the head was, continue the neck upwards into a rounded, fur-covered end, so the head
can overlap it later. Where the tail was, continue the orange fur smoothly. No holes and
no cut edges.
Same stripes, colours and flat vector style, no outline. Centred, large, transparent
background, no text. Square image.
```

## Prompt 7: tail

```
Using the attached kitten as the exact reference, draw ONLY its tail, with the same stripes
and cream tip. The base is at the top right with a full rounded end. The tail curves out
to the left, then down and back to the right, ending in the cream tip, as in the reference.
Same colours and flat vector style, no outline. Centred, large, transparent background, no
text. Square image.
```

## Prompt 8: walking body

```
Using the attached kitten as the exact reference, draw ONLY the torso of the same kitten
standing on four legs, seen from the side and facing right: chest, back, belly and hips.
No head, no legs and no tail. The neck at the upper right has a rounded, fur-covered end.
Where the legs and tail would be, continue the fur smoothly. One complete closed shape, no
holes and no cut edges.
Same stripes, cream chest, colours and flat vector style, no outline. Centred, large,
transparent background, no text. Square image.
```

Save it as `body_walk.png`. **Attach it together with `reference.png` for prompt 9.**

## Prompt 9: two legs, one picture each

Send this twice, the second time with the last line changed.

```
Using the attached pictures of the same kitten as the exact reference, draw ONLY ONE leg
for the walking body, seen from the side and facing right, straight down. The top is a
full rounded end, not a cut edge. Stripes on the upper part, cream paw at the bottom,
pointing right.
Same colours and flat vector style, no outline. Only one leg in the picture. Centred,
large, transparent background, no text. Square image.
Which leg: a FRONT leg, slim and straight.
```

Second time: `Which leg: a HIND leg, with a rounded thigh and a natural bent cat ankle.`

## Prompt 10: book

```
In the same flat vector style as the attached kitten, with no outline, draw one small open
book lying flat on the floor, seen from the front and slightly above. Cream pages with a
few soft grey lines instead of text, and a teal cover (#3D8B8B) showing as a thin border.
No letters and no symbols. No shadow on the ground.
Only the book, centred, transparent background. Square image.
```

## Saving the pictures

Put them in `assets/buddy/cat/baby/final/` with exactly these names:

| Prompt | File name |
|---|---|
| 2 | `head_happy.png` |
| 3 | `head_focused.png` |
| 4 | `head_sleepy.png` |
| 5 | `head_grumpy.png` |
| 6 | `body_sit.png` |
| 7 | `tail.png` |
| 8 | `body_walk.png` |
| 9, first time | `leg_front.png` |
| 9, second time | `leg_back.png` |
| 10 | `book.png` |

Keep `reference.png` in `docs/art/`.

**Sizes do not have to match**, except the four heads: those should be the same size and in
the same place. The other pieces are resized and lined up in the game.

## Fix-it lines

- Too much like a mascot: `Less like a mascot. Natural cat anatomy, slimmer body, smaller head, sitting like a real cat.`
- An outline appeared: `Remove the outline around the shapes. Separate them by colour only.`
- Too realistic or shaded: `Simpler. Flat vector shapes only, no gradients and no fur texture.`
- Kitten changed: `This does not match the attached reference. Match its exact face, stripe pattern, colours and proportions.`
- Extra parts: `Draw only the [tail]. Remove everything else.`
- Background is not see-through: `Make the background fully transparent.` If it still fails: `Use a plain solid bright green background (#00FF00).` I can remove the green for you.
