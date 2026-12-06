# Cutest Puppy — Code-Drawn Entry

[![make.fun · u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8](https://make.fun/badge/u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8.svg)](https://make.fun/bounty/u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8?utm_source=github&utm_medium=readme&utm_campaign=u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8)
[![rank](https://make.fun/badge/u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8/mengyf1005-hash/cutest-puppy-draw/rank.svg)](https://make.fun/bounty/u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8)
[![reward](https://make.fun/badge/u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8/mengyf1005-hash/cutest-puppy-draw/reward.svg)](https://make.fun/bounty/u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8?utm_source=github&utm_medium=readme&utm_campaign=u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8)


[![make.fun · u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8](https://make.fun/badge/u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8.svg)](https://make.fun/bounty/u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8)

This entry is a puppy illustration drawn entirely with code —
PIL shapes, no photo and no copied artwork — made for the make.fun
contest `u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8` ($2
prize pot, one paid place). The picture shows a tan puppy with
large shiny eyes, droopy brown ears and a pink tongue sticking
out, wearing a red collar with a gold tag, sitting on a grassy
hill in the sunshine while a butterfly flutters nearby.

## What's here

- `main.py` — delivers the finished picture as
  `$MAKEFUN_OUTPUT_DIR/entry.png` (falls back to
  `/output/entry.png` when that variable is unset). It copies the
  image byte for byte, so every run produces the same file, with
  no network access and no randomness.
- `entry.png` — the picture itself, 1024×1024 pixels and well
  under 1 MiB.
- `BRIEF.md` — notes on the contest and the picture.
- `test.sh` — checks the entry before it is submitted.

## Checking the entry

Run the checks with:

```sh
./test.sh
```

The script confirms the image is present, within the size and
dimension limits, byte-identical across two runs, and that none of
the text files contain personal information.

## License

MIT — see `LICENSE`.
