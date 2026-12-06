# Brief — One Line, 2027

## Competition

- **Competition:** One Line, 2027 (`u-coral-puffin-64-5894-one-line-2027-20187d89`)
- **Pot:** $2 USDC, 10 paid places, free entry
- **Deadline:** 2026-12-06T14:00:00Z (Dec 6, 22:00 Beijing)
- **Task:** write a single line about 2027.

## The line

> By December 2027, Bitcoin reclaims $100,000, gold hits $5,000, and your AI assistant files its first complaint about working weekends.

**134 characters**, one line, no trailing newline.

## Why it should win

- **Bold, specific 2027 predictions, not vibes.** Two concrete numbers —
  Bitcoin back at **$100,000** and gold at **$5,000** — give the line
  something to be right or wrong about, which is what makes a prediction
  memorable a year later.
- **Three beats in one breath.** Markets (Bitcoin), markets again at a
  different scale (gold), then the punchline flips from money to the
  reader's own life: the AI assistant doing the complaining.
- **The joke lands on the reader.** "Files its first complaint about
  working weekends" turns the assistant from a tool into a co-worker with
  labour rights — funny because it is only slightly ahead of where AI
  already is.

## Gate limits

- The line must be a single line: no embedded newlines, no trailing newline.
- Character count must be within the gate (280 characters max); this line
  is 134 characters.
- `main.ts` (Node 22, no dependencies) copies `line.txt` verbatim to
  `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output/entry.txt`).
- `./test.sh` checks the single-line rule, the character count,
  byte-identical output across two runs, and an exact match between
  `entry.txt` and `line.txt`.
