#!/usr/bin/env python3
"""Draw the Cutest Puppy - u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8.

This program delivers the entry image for the competition. The puppy
picture itself lives in the repository as entry.png: a code-drawn
illustration of a tan puppy with big glossy eyes, floppy brown ears,
a pink tongue and a red collar with a gold tag, sitting on a sunny
grass hill with a butterfly. This script does not redraw or alter
the picture; it simply places an exact copy of it at
$MAKEFUN_OUTPUT_DIR/entry.png (default /output/entry.png).

Copying is byte-for-byte, so the result is deterministic: every run
writes the identical file, with no network access and no randomness.
"""
import os
import shutil
from pathlib import Path

SOURCE_NAME = "entry.png"


MAX_ENTRY_BYTES = 1_048_576  # 1 MiB


def main() -> None:
    here = Path(__file__).resolve().parent
    source = here / SOURCE_NAME
    if not source.is_file():
        raise SystemExit(f"error: {source} not found")
    src_size = source.stat().st_size
    if src_size == 0:
        raise SystemExit(f"error: {source} is empty")
    if src_size > MAX_ENTRY_BYTES:
        raise SystemExit(
            f"error: {source} is {src_size} bytes, over the 1 MiB limit"
        )
    out_dir = Path(os.environ.get("MAKEFUN_OUTPUT_DIR", "/output"))
    out_dir.mkdir(parents=True, exist_ok=True)
    dest = out_dir / SOURCE_NAME
    shutil.copyfile(source, dest)
    if dest.stat().st_size != src_size:
        raise SystemExit(
            f"error: copied {dest} is {dest.stat().st_size} bytes, "
            f"expected {src_size}"
        )
    print(f"wrote {dest} ({dest.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
