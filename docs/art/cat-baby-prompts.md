# Baby cat: picture prompts for ChatGPT

The cat is a paper puppet: the game moves separate pieces (head, body, arm, leg, tail).
You need 10 small pictures. The game mirrors the arm and the leg, so draw only one of each.

## How to use this

1. Do everything in **one ChatGPT chat**, in order, so the cat stays the same.
2. Paste prompt 1. Ask for changes until you love the cat. Everything else copies it.
3. Save that picture as `reference.png`. **Attach it again with every later prompt.**
4. If a piece looks wrong, use the fix-it lines at the bottom.

## Prompt 1: the reference cat

```
Design an original baby cat character for a study app used by students aged 11 to 18.
Cute, but not babyish.

Pose: standing upright on two legs, seen exactly from the front, perfectly symmetrical
except for the tail. Arms hang straight down, slightly away from the body. Legs straight
and slightly apart. The tail is fully visible, curving out to the right side.

Proportions: big round head, about half of the total height. Small bean-shaped body.
Short stubby arms and legs with simple rounded paws and no fingers. Two rounded
triangle ears.

Face: calm, friendly smile, simple oval eyes, tiny nose, small whiskers.

Style: flat and simple, like a clean vector sticker. Solid colours only. No shading, no
gradients, no texture, no shadows. Even, medium-thick dark brown outline (#4A3228).

Colours: warm orange fur (#F4A259), cream belly, muzzle and paw tips (#FFF1DC), soft pink
inner ears and nose (#F2A0A0). No stripes, no clothes, no accessories.

One cat only, whole body visible, centred, with empty space around it. Transparent
background. No text. Square image.
```

## Prompt 2: head without a face

```
Using the attached cat as the exact reference, draw ONLY its head, from the front.
Keep the ears, inner ears, cream muzzle patch, head shape, colours and outline identical.
Remove the eyes, nose, mouth and whiskers completely: the face area must be blank fur.
No neck and no body. The outline goes all the way around the head.
Same flat style, no shading. Centred, large, transparent background, no text. Square image.
```

## Prompt 3: body

```
Using the attached cat as the exact reference, draw ONLY its body: the bean-shaped torso
with the cream belly, from the front. No head, arms, legs or tail. Where those were
attached, continue the fur and the outline smoothly, so it is one complete closed shape
with no holes or cut edges.
Same colours, outline and flat style, no shading. Centred, large, transparent background,
no text. Square image.
```

## Prompt 4: one arm

```
Using the attached cat as the exact reference, draw ONLY ONE of its arms, hanging straight
down, perfectly vertical. The shoulder end at the top is a full rounded end, not a cut
edge. The cream paw tip is at the bottom.
Same colours, outline and flat style, no shading. Only one arm in the picture. Centred,
large, transparent background, no text. Square image.
```

## Prompt 5: one leg

```
Using the attached cat as the exact reference, draw ONLY ONE of its legs, straight and
perfectly vertical, from the front. The hip end at the top is a full rounded end, not a
cut edge. The cream paw is at the bottom.
Same colours, outline and flat style, no shading. Only one leg in the picture. Centred,
large, transparent background, no text. Square image.
```

## Prompt 6: tail

```
Using the attached cat as the exact reference, draw ONLY its tail. The base is at the
bottom left with a full rounded end, and the tail curves up to the right in a gentle
S shape.
Same colours, outline and flat style, no shading. Centred, large, transparent background,
no text. Square image.
```

## Prompts 7 to 10: four faces

Send this four times, changing only the last line.

```
Using the attached cat as the exact reference, draw ONLY its facial features: eyes, nose,
mouth and whiskers, floating on a transparent background. Do NOT draw the head, fur, ears
or muzzle patch. Keep the features in the same positions and at the same size relative to
each other as in the reference.
Same dark brown line colour and flat style, no shading, no text. Centred. Square image.
Expression: HAPPY. Open oval eyes and a small warm smile.
```

Last line for the other three:

- **Focused:** `Expression: FOCUSED. Eyes half lowered, looking down as if reading, small straight mouth.`
- **Grumpy:** `Expression: GRUMPY. Slanted eyebrows, narrowed eyes, small pouting frown. Funny, not scary.`
- **Sleepy:** `Expression: SLEEPY. Eyes closed as two soft downward curves, tiny relaxed mouth.`

## Prompt 11: book

```
In the same flat sticker style and with the same dark brown outline as the attached cat,
draw one small open book seen from the front, as if someone behind it is holding it up to
read. We see the outside covers: plain teal (#3D8B8B) with a slightly darker spine and a
thin cream edge of pages at the top. No title, no letters, no symbols.
No shading. Only the book, centred, transparent background, no text. Square image.
```

## Saving the pictures

Put them in `assets/buddy/cat/baby/final/` with exactly these names:

| Prompt | File name |
|---|---|
| 2 | `head.png` |
| 3 | `body.png` |
| 4 | `arm.png` |
| 5 | `leg.png` |
| 6 | `tail.png` |
| 7 | `face_happy.png` |
| 8 | `face_focused.png` |
| 9 | `face_grumpy.png` |
| 10 | `face_sleepy.png` |
| 11 | `book.png` |

Keep `reference.png` in `docs/art/`. The young and grown cats will be made from it later.

**Sizes do not have to match.** The pieces are resized and lined up in the game.

## Tidy-up in Krita (free), only if needed

- **Background is not see-through** (white, or a painted grey checkerboard): choose the
  Contiguous Selection tool, click the background, press Delete, and save as PNG.
- **Specks or leftover bits:** erase them.

## Fix-it lines

- Cat changed: `This does not match the attached reference. Match its exact colours, outline thickness and proportions.`
- Shading appeared: `Remove all shading, highlights and gradients. Flat solid colours only.`
- Extra parts: `Draw only the [arm]. Remove everything else.`
- Background is not see-through: `Make the background fully transparent.` If it still fails: `Use a plain solid bright green background (#00FF00).` Then delete the green in Krita.
