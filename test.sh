#!/usr/bin/env bash
# Tests for the One Line, 2027 entry.
# Checks: (a) line.txt is a single line with no trailing newline,
# (b) its character count is within the gate, (c) running main.ts twice
# produces byte-identical entry.txt, (d) entry.txt matches line.txt exactly.
set -euo pipefail
cd "$(dirname "$0")"

MAX_CHARS=280

fail() { echo "FAIL: $1"; exit 1; }

# (a) Single line, no trailing newline.
[ -s line.txt ] || fail "line.txt is empty"
[ "$(wc -l < line.txt)" -eq 0 ] || fail "line.txt contains a newline (must be a single line)"
[ -n "$(tail -c 1 line.txt)" ] || fail "line.txt ends with a trailing newline"

# (b) Character count within the gate.
COUNT="$(wc -m < line.txt)"
COUNT="${COUNT//[[:space:]]/}"
[ "$COUNT" -ge 1 ] || fail "line.txt has no characters"
[ "$COUNT" -le "$MAX_CHARS" ] || fail "line.txt is $COUNT chars, over the $MAX_CHARS-char gate"
echo "Char count: $COUNT (gate: at most $MAX_CHARS)"

# (c) Run main.ts twice into a scratch directory; outputs must be byte-identical.
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
MAKEFUN_OUTPUT_DIR="$TMP/run1" node main.ts
MAKEFUN_OUTPUT_DIR="$TMP/run2" node main.ts
[ -f "$TMP/run1/entry.txt" ] || fail "first run produced no entry.txt"
[ -f "$TMP/run2/entry.txt" ] || fail "second run produced no entry.txt"
cmp -s "$TMP/run1/entry.txt" "$TMP/run2/entry.txt" \
  || fail "two runs of main.ts produced different entry.txt files"

# (d) entry.txt must match line.txt exactly, byte for byte.
cmp -s "$TMP/run1/entry.txt" line.txt \
  || fail "entry.txt differs from line.txt"

echo "PASS: line is a single line of $COUNT chars, two runs are byte-identical, and entry.txt matches line.txt exactly"
