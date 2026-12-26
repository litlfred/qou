#!/usr/bin/env bun
/**
 * refresh-authors-note.ts — keep the formalisation note's Lean-coverage
 * numbers live. qou's settings for the platform's
 * folio-assistant-sci/scripts/refresh-authors-note.ts, which does the work:
 * the note is appendix-formalisation-notes/formalisation-coverage.md and the
 * witness introduction/lean-coverage.json.
 *
 *   bun run scripts/refresh-authors-note.ts          # rewrite the note and witness
 *   bun run scripts/refresh-authors-note.ts --check  # exit 1 if stale
 *
 * qou's fork merged into the platform in folio-assistant-sci PR 336 and is in
 * the Recycle Bin (fsh-guts/retired-scripts/t11-forks/); bean qou-aq9i.
 */
import { spawnSync } from "child_process";
import { existsSync } from "fs";
import { join, resolve } from "path";

const ROOT = resolve(import.meta.dir, "..");
const tool = ["folio-assistant-sci", "folio-assistant/folio-assistant-sci"]
  .map((d) => join(ROOT, d, "scripts", "refresh-authors-note.ts"))
  .find(existsSync);
if (!tool) {
  console.error("refresh-authors-note: folio-assistant-sci is not mounted; run ./scripts/mount-fsh-guts.sh");
  process.exit(1);
}
const r = spawnSync(
  "bun",
  [
    "run", tool,
    "--paper", "quantum-observable-universe",
    "--note", "appendix-formalisation-notes/formalisation-coverage.md",
    "--witness", "introduction/lean-coverage.json",
    ...process.argv.slice(2),
  ],
  { cwd: ROOT, stdio: "inherit" },
);
process.exit(r.status ?? 1);
