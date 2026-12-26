#!/usr/bin/env bun
/**
 * Append an agent (or human) reviewer entry to a block's QA verdicts: qou's
 * entry point to the platform's cat-harness-tools/pipeline/qa-agent-entry.ts,
 * which does the work (arguments unchanged: --block, --criterion, --result,
 * --severity, --evidence, --notes, --id; see that file).
 *
 *   bun run folio/pipeline/qa-agent-entry.ts --block <block.md> --criterion <id> \
 *     --result pass|fail|warn|n/a [--evidence "..."] [--notes "..."]
 *
 * The one thing qou adds: it installs the Lean layer with qou's package list
 * first (scripts/preload-registry.ts, as scripts/run-validate.ts does). Without
 * it the platform resolves no lean.ref, so a verdict on a block whose Lean
 * lives at the Lake path carries no `lean` hash and reads stale from the
 * moment it is written (measured 2026-11-16: 48 such verdicts).
 *
 * qou's fork of the writer, and its two tests (now ported in the platform as
 * qa-agent-entry.test.ts), are in the Recycle Bin
 * (fsh-guts/retired-scripts/t11-forks/); bean qou-aq9i.
 */
import { existsSync } from "node:fs";
import { join, resolve } from "node:path";

const ROOT = resolve(import.meta.dir, "..", "..");
await import(join(ROOT, "scripts", "preload-registry.ts"));
const writer = [ROOT, join(ROOT, "folio-assistant")]
  .map((b) => join(b, "cat-harness-tools", "pipeline", "qa-agent-entry.ts"))
  .find(existsSync);
if (!writer) {
  console.error("qa-agent-entry: cat-harness-tools is not mounted; run ./scripts/mount-fsh-guts.sh");
  process.exit(1);
}
await import(writer);
