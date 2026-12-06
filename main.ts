// One Line, 2027 — u-coral-puffin-64-5894-one-line-2027-20187d89
// This program writes the entry line, exactly, to <output>/entry.txt.
// No trailing newline: the file holds the line and nothing else, so its
// character count is the line's character count (134).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "By December 2027, Bitcoin reclaims $100,000, gold hits $5,000, and your AI assistant files its first complaint about working weekends.";

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
