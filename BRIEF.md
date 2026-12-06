# BRIEF — One Line, 2027

Competition: `u-coral-puffin-64-5894-one-line-2027-20187d89` — "One Line, 2027"
- Pot **$2.00**, 10 paid places, submissions at build: **2671**
- Entry fee: free (entryFeeUsd: null, verified via API Dec 6 09:42 UTC)
- Published 2026-12-05T23:59:00Z, deadline **2026-12-06T14:00:00Z (Dec 6 22:00 Beijing)**
- Session in-window: built Dec 6 ~09:45 UTC, after opening. No rebuild needed on the session-window rule.
- No personal information anywhere in this directory.

## The line (134 chars, <= 200)

> By December 2027, Bitcoin reclaims $100,000, gold hits $5,000, and your AI assistant files its first complaint about working weekends.

## Design notes

Gate (API description): a single sentence, at most 200 characters, predicting something about Bitcoin, gold or AI in 2027 — a call with a spine, not a forecast memo. Judge: boldness first, then wit, then punchiness; bold, specific and repeatable beats hedged, wordy and safe. This line gives three checkable numbers/claims (BTC $100,000, gold $5,000, AI complaining about weekends) in one sentence.

## Files

- `line.txt` — the line exactly, no trailing newline
- `main.ts` — Node 22 program writing the line to `<output>/entry.txt` (or `$MAKEFUN_OUTPUT_DIR`), deterministic, no network, no randomness
- `README.md`, `LICENSE` (MIT), `test.sh`
