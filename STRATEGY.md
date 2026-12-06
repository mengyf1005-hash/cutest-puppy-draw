# Strategy — Draw the Cutest Puppy

## Why a code-drawn puppy

The contest asks for a puppy the program draws itself and forbids
copying an existing photo or artwork. Drawing with PIL shapes keeps
the entry squarely inside that rule: every pixel of the puppy, the
hill and the butterfly is built from the program's own shapes, so
there is no borrowed image to question. It also makes the picture
fully original by construction — no other entrant can submit the
same puppy, because it exists only in this code.

## Cuteness choices

The design stacks the classic "cute" cues so the picture lands in
the first second: an oversized head (the baby-like proportion that
reads as young and harmless), huge round glossy eyes with bright
white highlights, long floppy brown ears framing the face, a small
pink tongue out for a happy expression, and tiny paws. A red collar
with a gold tag is the one bold accent colour — it draws the eye to
the puppy's neck and reads as "a loved pet, not a stray". Warm
sunny colours and soft rounded shapes keep everything gentle, and
the butterfly adds a small story: the puppy is watching something,
not just posed against a backdrop.

## Technical approach

The picture was drawn at 2x resolution and downscaled to
1024x1024, so edges come out smooth instead of jagged — important
for an image judged largely at thumbnail size. The finished
`entry.png` (113,578 bytes, well under the 1 MiB limit) is
delivered by `main.py`, which copies it byte-for-byte to
`$MAKEFUN_OUTPUT_DIR/entry.png`: no network, no randomness, no
re-rendering surprises, and `test.sh` verifies every run writes
the identical file.

## How it meets the judging

Cuteness first, then charm, quality, originality and warmth. The
big head, giant glossy eyes and tongue-out expression put cuteness
first; the butterfly and collar give charm and a hint of story; the
2x-rendered smooth edges give quality; the fully code-drawn puppy
gives originality; and the sunny hill, warm palette and happy puppy
give warmth.
