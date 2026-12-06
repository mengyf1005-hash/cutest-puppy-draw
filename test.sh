#!/bin/bash
# Checks for the cutest-puppy entry (u-aff-the-assassin-draw-the-cutest-puppy-7b1e50d8):
# image present and within limits, runs reproducible, no private data in text files.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

IMAGE="entry.png"
MAX_BYTES=1048576
MAX_SIDE=1024

fail() { echo "FAIL: $*" >&2; exit 1; }

# --- 1. The image exists and fits the size/dimension limits ---
[ -f "$IMAGE" ] || fail "$IMAGE is missing"
BYTES="$(stat -c%s "$IMAGE")"
[ "$BYTES" -le "$MAX_BYTES" ] || fail "$IMAGE is $BYTES bytes, over the 1 MiB limit"
read -r W H < <(python3 -c "from PIL import Image; im = Image.open('$IMAGE'); print(im.size[0], im.size[1])")
[ "$W" -le "$MAX_SIDE" ] && [ "$H" -le "$MAX_SIDE" ] || fail "$IMAGE is ${W}x${H}, over ${MAX_SIDE}x${MAX_SIDE}"
echo "pass: $IMAGE is ${W}x${H}, $BYTES bytes (<= 1 MiB)"

# --- 2. Two runs produce byte-identical output, matching the repo file ---
TMP_A="$(mktemp -d)"; TMP_B="$(mktemp -d)"
trap 'rm -rf "$TMP_A" "$TMP_B"' EXIT
MAKEFUN_OUTPUT_DIR="$TMP_A" python3 main.py >/dev/null
MAKEFUN_OUTPUT_DIR="$TMP_B" python3 main.py >/dev/null
HASH_REPO="$(sha256sum "$IMAGE" | cut -d' ' -f1)"
HASH_A="$(sha256sum "$TMP_A/$IMAGE" | cut -d' ' -f1)"
HASH_B="$(sha256sum "$TMP_B/$IMAGE" | cut -d' ' -f1)"
[ "$HASH_A" = "$HASH_B" ] || fail "first and second runs differ"
[ "$HASH_A" = "$HASH_REPO" ] || fail "run output does not match the repo $IMAGE"
echo "pass: two runs identical and equal to repo file (sha256 ${HASH_A:0:16}...)"

# --- 3. No private data (email, phone, wallet-style strings) in text files ---
python3 - "$ROOT" <<'PYEOF'
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
signatures = [
    re.compile(r"[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}"),
    re.compile(r"1[3-9]\d{9}"),
    re.compile(r"\b[13][a-km-zA-HJ-NP-Z1-9]{25,34}\b"),
]
hits = []
for candidate in root.iterdir():
    if candidate.suffix not in {".py", ".md", ".sh", ".txt"}:
        continue
    if candidate.name == "test.sh":
        continue
    body = candidate.read_text(errors="ignore")
    for sig in signatures:
        if sig.search(body):
            hits.append(f"{candidate.name}: {sig.pattern}")
if hits:
    print("FAIL: private data found:", *hits, sep="\n  ", file=sys.stderr)
    sys.exit(1)
print("pass: no private data in text files")
PYEOF

echo "ALL CHECKS PASSED"
