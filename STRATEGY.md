# Strategy — Draw the Cutest Puppy

## Goal
Win the first glance. The judge picks the cuter image in a pair, weighing
cuteness first, then craft, originality, and fit to the theme. Everything in
this entry is aimed at an instant "aww" before any detail is examined.

## The cuteness play
- **Oversized head, tiny body.** A puppy whose head is too big for its body
  reads as young and vulnerable at any size.
- **Huge round eyes with bright highlights.** Two big glossy eyes, each with
  a white sparkle, are the first thing the viewer meets.
- **Floppy brown ears** framing the face, a small dark nose, and a pink
  tongue out — the classic happy-puppy face.
- **Red collar with a gold tag.** One warm accent that says "loved pet" and
  gives the composition a focal point below the face.
- **Sunny setting.** A grassy hill, warm sunshine, soft sky, and a small
  butterfly for a touch of story: the puppy is out on a good day, not posed
  in a void.

## Craft
- Drawn entirely with code (PIL shapes): every ear, eye, paw, and blade of
  grass is a shape placed on purpose, so the image is original work, not a
  copy of any photo or artwork.
- Rendered at 2x and downscaled for smooth, anti-aliased edges.
- Warm, saturated but natural colours; nothing garish, nothing washed out.
- Centered composition with breathing room — the puppy fills the frame
  without touching the edges.

## Delivery
`main.py` places the finished 1024x1024 image, byte-for-byte, at
`$MAKEFUN_OUTPUT_DIR/entry.png` (default `/output/entry.png`). No network,
no randomness, no re-encoding: every run produces the identical file, so the
judge always sees exactly the image described above.
