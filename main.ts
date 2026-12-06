// One Line, 2027 — entry runner.
//
// Reads the judged line from line.txt and writes it byte-for-byte to
// $MAKEFUN_OUTPUT_DIR/entry.txt (default /output/entry.txt when the
// environment variable is unset). The output is verbatim: no trailing
// newline is added, nothing is trimmed or reformatted.
//
// Deterministic, no network, no randomness, no dependencies (Node 22+).
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

// The entry line lives in line.txt next to this script, so the judged
// content is data, not code — this file only copies it through.
const here = dirname(fileURLToPath(import.meta.url));
const line = readFileSync(join(here, "line.txt"), "utf8");

// Fail fast instead of silently shipping a bad entry: the gate requires
// exactly one line, so any newline (including a trailing one) is an error.
if (line.includes("\n") || line.includes("\r")) {
  throw new Error("line.txt must be a single line with no trailing newline");
}

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
const outPath = join(outDir, "entry.txt");

mkdirSync(outDir, { recursive: true });
writeFileSync(outPath, line, "utf8");
