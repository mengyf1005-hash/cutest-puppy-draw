# Brief — Draw the Cutest Puppy

## The contest

- Slug: `u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8`
- Prize pot: $2.00, with a single paid place
- Entry fee: free — nothing to pay to enter
- Deadline: Dec 7, 04:35 CST (2026-12-06T20:35:00Z)
- Contest published: 2026-12-05T20:37:04Z; this entry was built on
  Dec 6 around 09:50 UTC, inside the window
- Submissions at build time: 1,950

## What the picture shows

The contest asks for a puppy drawn by the program itself — shapes,
pixels or procedural drawing — and forbids copying an existing
photo or piece of artwork. This entry follows that rule: `main.py`
draws the puppy using only PIL shapes. The result is a tan puppy
with big glossy eyes, floppy brown ears, a pink tongue, and a red
collar with a gold tag, sitting on a grass hill beneath a sunny
sky with a butterfly. Nothing is copied in from an image file;
the drawing is the program. It is rendered at double size and
scaled down so the edges come out smooth.

The picture is designed to read as cute at a glance: an oversized
head, huge round eyes with bright highlights, small paws, the
tongue out, warm sunny colours, and soft rounded shapes
throughout.

## Files in this folder

- `main.py` — delivers the puppy picture to
  `$MAKEFUN_OUTPUT_DIR/entry.png` (default `/output/entry.png`);
  deterministic, no network, no randomness
- `entry.png` — the finished picture, kept in the repo so it can
  be reviewed as-is
- `README.md` — overview of the entry and how to check it
- `BRIEF.md` — this file
- `LICENSE` — MIT license
- `test.sh` — size, dimension, determinism and privacy checks
