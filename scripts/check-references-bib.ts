#!/usr/bin/env bun
/**
 * check-references-bib — is the committed `references.bib` what
 * `folio/schema/references.ts` generates? Writes nothing in the tree.
 *
 * C9 story B2 (issue #7528, bean `qou-8tlx`). `references.bib` is DERIVED from
 * the CSL-JSON bibliography by the platform's `export-bibtex.ts`, and a
 * committed copy of derived data drifts silently. This regenerates it into a
 * temp file and compares, ignoring only the `% Generated:` timestamp line,
 * which differs on every run by construction.
 *
 *   bun run scripts/check-references-bib.ts            # exit 0 current, 1 drift, 2 could not run
 *   bun run scripts/check-references-bib.ts --write    # regenerate references.bib in place;
 *                                                      # exit 3, writing nothing, if that would drop an entry
 *
 * Both modes call the platform generator (`buildBibtex` from
 * cat-harness-tools/pipeline/export-bibtex.ts) after configuring the registry,
 * so there is one generator and qou only supplies the entries.
 *
 * Until 2026-11-21 this script imported export-bibtex for its side effect and
 * pushed `--out` onto argv. The platform's CLI block runs only under
 * `import.meta.main`, which is false on import, so nothing was ever written and
 * every run ended in "could not regenerate" (exit 2): the drift check could not
 * report drift. It now calls the exported function directly.
 *
 * `--write` refuses (exit 3, nothing written) when the committed `references.bib`
 * holds an entry whose key is not in `folio/schema/references.ts`: regenerating
 * would silently drop a hand-added entry (2026-12-18: ten electroweak-vev entries
 * added by hand in fc175bcc0f1 were lost this way in 3c572585b22). Add each listed
 * key as `folio/references/<key>.json` plus an ORDER line, then rerun. The check
 * mode lists the same keys in its drift report. There is no override flag.
 *
 * Like `run-validate-references.ts`, the registry must be configured BEFORE the
 * platform module is imported: `export-bibtex.ts` does its work at module scope.
 */
import { existsSync, readFileSync, writeFileSync } from "node:fs";
import { join, resolve } from "node:path";

const ROOT = resolve(import.meta.dir, "..");
// The platform layers: mounted at the root (index.lock.json), else behind the
// folio-assistant/ link that scripts/setup-folio-assistant.sh makes, which is
// what a CI runner has (scripts/lib/platform-root.sh, same order). A static
// `../cat-harness-tools/...` import made this exit 2 on every runner.
const PLAT = existsSync(join(ROOT, "cat-harness-tools/package.json"))
  ? ROOT
  : join(ROOT, "folio-assistant");
const committed = join(ROOT, "references.bib");
const write = process.argv.includes("--write");

let generated: string;
let sourceIds: Set<string>;
try {
  const { configureReferenceRegistry } = await import(
    join(PLAT, "cat-harness-tools/pipeline/references-registry-di")
  );
  const bib = await import("../folio/schema/references");
  sourceIds = new Set(bib.references.map((r: { id: string }) => String(r.id)));
  configureReferenceRegistry({
    references: bib.references,
    referenceMap: bib.referenceMap,
    CSLEntrySchema: bib.CSLEntrySchema,
  });
  const { buildBibtex } = await import(join(PLAT, "cat-harness-tools/pipeline/export-bibtex"));
  generated = buildBibtex(bib.references, ROOT);
} catch (e) {
  console.error(`? could not regenerate references.bib: ${(e as Error).message}`);
  process.exit(2);
}

// Keys of entries in the committed .bib that references.ts does not have.
// Regenerating would drop them, so --write refuses while any exist.
const committedText = readFileSync(committed, "utf8");
const committedKeys = [...committedText.matchAll(/^@\w+\s*\{\s*([^,\s]+)\s*,/gm)].map((m) => m[1]);
const missing = [...new Set(committedKeys.filter((k) => !sourceIds.has(k)))];
const reportMissing = () => {
  console.error(`✗ references.bib has ${missing.length} entr${missing.length === 1 ? "y" : "ies"} not in folio/schema/references.ts:`);
  for (const k of missing) console.error(`    ${k}`);
  console.error("  Add each as folio/references/<key>.json plus an ORDER line in folio/schema/references.ts, then rerun.");
};

if (write) {
  if (missing.length) {
    reportMissing();
    console.error("  --write refused: regenerating would drop these entries. Nothing written.");
    process.exit(3);
  }
  writeFileSync(committed, generated);
  console.log(`wrote ${committed} (${generated.split("\n").length} lines)`);
  process.exit(0);
}

const strip = (s: string) => s.split("\n").filter((l) => !l.startsWith("% Generated:")).join("\n");
const want = strip(generated);
const have = strip(committedText);
if (want === have) {
  console.log("✓ references.bib matches folio/schema/references.ts");
  process.exit(0);
}
const a = have.split("\n");
const b = want.split("\n");
let i = 0;
while (i < a.length && i < b.length && a[i] === b[i]) i++;
console.log(`✗ references.bib has drifted from folio/schema/references.ts (${a.length} vs ${b.length} lines; first difference at line ${i + 1})`);
console.log(`  committed: ${a[i] ?? "<end>"}`);
console.log(`  generated: ${b[i] ?? "<end>"}`);
if (missing.length) reportMissing();
process.exit(1);
