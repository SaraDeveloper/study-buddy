# study-buddy design

A study game for middle and high school students. It should be fun and improve focus.

## Agreed design

- **Buddy.** A flat, simple 2D animal, animated as a paper puppet (separate head, body,
  arms, legs, tail and swappable faces). The student picks one of three eggs by its hint;
  it hatches after the first finished study session and the student names it. With only
  the cat so far, the surprise is the coat colour. Dog and panda come later.
- **Growing up.** Baby, young, grown. Follows permanent strength and never goes backwards.
- **Timer.** The buddy is the pomodoro timer: it studies when the student studies and
  takes breaks when they do. More break activities later (snack, window, dance).
- **Focus guard.** When a distracting app or site opens, the buddy grows, turns grumpy and
  blocks the screen. On YouTube it asks "is this for studying?" and checks in again after
  about ten minutes. Can be turned off, starting from the next session. Desktop and
  Android tablets only: iPhone and iPad do not allow it.
- **Review.** Questions pop up every 30 to 60 minutes, also about other upcoming tests,
  hard ones first. Multiple choice (or one-word answers) in pop-ups; flip cards and short
  answers in review sessions. Wrong choices are borrowed from other cards of the subject.
  Short answers forgive small typos; long ones are marked by the student.
- **Exam blob.** Each test is a scribbly, foggy "distraction blob" in its subject's colour.
  The contest is never violent. Correct answers shrink it, distraction strengthens it.
  If it wins, the buddy is tired and gains energy more slowly that day; one clean focus
  session removes the penalty.
- **Energy and strength.** Energy resets every morning. Strength is permanent.
- **Privacy.** Users are minors. Data stays on the device, no account. Anything using AI
  is an optional extra that needs a parent's okay.

## Build order

1. Buddy and timer (then the egg as a short step)
2. Cards and pop-ups
3. Focus guard
4. Exam blob, energy, strength, growing up

Later, in any order: AI-made questions (accept, adjust or delete each one), file uploads,
tablets, dog and panda, the 3D island.

## Step 1 decisions (2026-12-30)

| Decision | Choice |
|---|---|
| Cat art | Made by the user in ChatGPT (`docs/art/cat-baby-prompts.md`). Stand-in art until then. |
| Cat look (changed) | Natural striped ginger kitten, three-quarter sitting view, flat vector without outlines. Four whole heads instead of swappable faces; sits to study with the book on the floor; walks on four legs in side view. The kitten is in the game; until the walking pictures exist, its breaks are relaxing and napping |
| Egg, hatching, naming | Not in step 1; the next small step |
| Dimension, platform | Flat 2D, Windows first |
| Lengths | 25 min study, 5 min break, 15 min break after every 4th session; adjustable |
| Finished session | Only one that runs to the end. Skipping goes to a short break and does not count |
| Sleep | A clock jump over 60 s pauses a study session. Breaks simply run out |
| After a break | The next study session waits for Start |
| Corner view | The cat sits at the screen edge and faces the middle, with its buttons in front of it. Cat size 50 to 200%, visibility 30 to 100% are settings. The cat runs to the opposite corner when the mouse comes near, unless Alt is held to click it; with that turned off it only fades |
