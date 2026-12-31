#!/usr/bin/env bun
/**
 * Run the validation pipeline, injecting the domain-specific values registry
 * into the folio-assistant generic platform.
 *
 * Standalone alternative to `bun run validate`; resolves the in-repo
 * `folio-assistant/` symlink via `../folio-assistant/` (imports are relative
 * to this file in repo `scripts/`).
 */

import { resolve } from "path";
import { realpathSync } from "fs";
import { execFileSync } from "child_process";
import { configureValueRegistry } from "../cat-harness-tools/pipeline/value-registry-di";
import { configureReferenceRegistry } from "../cat-harness-tools/pipeline/references-registry-di";
import { WITNESSED_VALUES, lookupValue, verifiedNames } from "../folio/values/registry";
import { configureChapterProfiles } from "../cat-harness-tools/pipeline/chapter-profile-registry-di";
import {
  CHAPTER_EXPECTED_REGIMES, CATEGORICAL_CHAPTERS, ARCHIMEDEAN_CHAPTERS,
  TERMS_NEEDING_DEFINITIONS, LEAN_MODULE_CHAPTERS,
} from "../folio/values/chapter-profiles";
import { configureLeanPackages } from "../folio-assistant-sci/pipeline/lean-formal-ref";
import { LEAN_PACKAGES } from "../schemas/lean-packages";
import { validateObjects } from "../cat-harness-tools/pipeline/validate";
import { scanNarrativeBlock, walkNarrativeMarkdowns } from "../folio/pipeline/negative-voice-audience-audit";

// Inject the domain-specific registries into the generic platform.
configureValueRegistry({
  WITNESSED_VALUES,
  lookupValue,
  verifiedNames,
});
configureLeanPackages(LEAN_PACKAGES);
// qou's chapter profiles (bean folio-assistant-saqd). The platform's checker
// module registers its own copy when it loads; this call runs after that
// import, and the last call wins.
configureChapterProfiles({
  chapterExpectedRegimes: CHAPTER_EXPECTED_REGIMES,
  categoricalChapters: CATEGORICAL_CHAPTERS,
  archimedeanChapters: ARCHIMEDEAN_CHAPTERS,
  termsNeedingDefinitions: TERMS_NEEDING_DEFINITIONS,
  leanModuleChapters: LEAN_MODULE_CHAPTERS,
});

const args = process.argv.slice(2);
const strict = args.includes("--strict");
const positional = args.filter(a => !a.startsWith("--"));
const dir = resolve(positional[0] || "folio/meqou-foundations");

/**
 * Resolve the platform (`folio-assistant`) commit actually being used.
 *
 * The checkers live in the separate `litlfred/folio-assistant` repo, reached
 * through an unpinned symlink that `scripts/setup-folio-assistant.sh` points at
 * a sibling clone of the DEFAULT branch. So the issue count this script prints
 * is a function of *two* inputs — the corpus and the platform — and only one of
 * them is visible in `git log`.
 *
 * Observed 2026-08-08: the same corpus commit (`455013fcf5`) reported
 * `10 issue(s)` against platform `e1030e8` and `29 issue(s)` against `e3c2d6b`,
 * on one machine in one session. Neither run was wrong; the baseline simply was
 * not well-defined, and two agents spent effort disagreeing about it. Printing
 * the SHA makes every quoted baseline self-describing. See bean `vbase` — the
 * real fix is to pin the platform, which this does not do.
 */
function platformVersion(): string {
  try {
    const link = realpathSync(resolve(import.meta.dir, "../folio-assistant"));
    const sha = execFileSync("git", ["-C", link, "rev-parse", "--short", "HEAD"], {
      encoding: "utf-8",
      stdio: ["ignore", "pipe", "ignore"],
    }).trim();
    return sha ? `${sha} (${link})` : `unknown (${link})`;
  } catch {
    return "unknown — could not resolve folio-assistant";
  }
}

console.log(`Validating content objects in: ${dir}${strict ? " [strict]" : ""}`);
console.log(`  platform (folio-assistant): ${platformVersion()}\n`);

/**
 * The bibliography has to PARSE before anything else is worth reporting.
 *
 * `validateObjects` checks content blocks and never imports
 * `folio/schema/references.ts`, so a syntactically broken bibliography —
 * every `\cite{}` in the paper unresolvable, `references.bib`
 * un-regenerable — was reported as "✓ Valid". Measured by breaking it on
 * purpose: `bun` refused the file with `Expected ";"` while this script
 * printed `Valid — 27 issue(s)` (bean qou-3vgs).
 *
 * One dynamic import settles it, because importing is exactly what fails.
 * Counting the entries as well, since a file that parses to an empty array
 * would also pass a bare import.
 */
try {
  const bib = await import("../folio/schema/references");
  const n = bib.references?.length ?? 0;
  if (n === 0) {
    console.error("  ✗ folio/schema/references.ts parsed but holds no entries");
    process.exit(1);
  }
  // Hand the loaded bibliography to the platform's registry (was --strict only until 2026-11-21).
  //
  // Without this, `cites-resolve` NO-OPS ("no reference registry configured")
  // and every `cites[]` entry goes unvalidated against `references.ts`. The
  // three members below are exactly `ReferenceRegistryAPI`, and this file
  // already has them loaded for the parse check above.
  //
  // Why --strict and not always: the check has NEVER run in this folio, and its
  // first run finds 13 unresolved citation keys across 10 blocks. Configuring it
  // unconditionally would take the default `run-validate` from `Valid — 14` to
  // `Invalid — 23` for everyone, on a backlog nobody has triaged. Several of the
  // 13 look like wrong-year typos of held entries (`dimofte-gaiotto-gukov2014`
  // vs the held `…2013`) and others are plainly distinct works (`macdonald1971`
  // "Spherical Functions" vs the held `macdonald1995`), so the fix is per-citation
  // research, not a rename sweep — repointing a citation at a different paper is
  // worse than a broken link. Bean `qou-cite`.
  //
  // Measured under --strict (platform 21498cc): 288 issues with the registry
  // forced off, 297 with it on. That is +9 for ten new citation lines, because
  // configuring the registry also SILENCES the `ℹ no reference registry
  // configured` line, which was itself being counted. 288 − 1 + 10 = 297.
  //
  // Do not read 297 as the citation debt: --strict also enables
  // `term-mention-coverage`, and 288 of the 297 are unwrapped glossary mentions
  // with no relation to citations.
  //
  // And do not read the 13 as one defect. Measured by importing this module
  // (810 entries) rather than grepping for a spelling, they split two ways:
  //
  //   * TEN keys appear ONLY in `.ts` cites[] arrays -- zero in any .md prose,
  //     zero in any Lean `-- Ref:`. They support no written claim, so nothing a
  //     reader sees is broken; they are metadata whose key was never added.
  //   * `manuscript` is a different thing entirely: AGENTS.md §1 instructs
  //     authors to use `[manuscript]` when no published reference exists, and
  //     4436 Lean `-- Ref:` sites do exactly that -- against a key that is not
  //     among the 810. The work it means IS held, as `leitner2026`.
  //
  // So the second class is a convention with no backing, not a typo, and its
  // fix is a decision (alias entry vs. re-key the convention) rather than
  // research. Both are recorded in bean `qou-cite`.
  // UN-GATED 2026-11-21 (bean qou-cite, step 4 of its own plan): every cites[]
  // key in folio/quantum-observable-universe now resolves, measured under
  // --strict at platform 82b3899 with zero cites-resolve issues, so the check
  // runs on every validate. The history below is why it was gated.
  configureReferenceRegistry({
    references: bib.references,
    referenceMap: bib.referenceMap,
    CSLEntrySchema: bib.CSLEntrySchema,
  });
  console.log(`  bibliography: ${n} entries, parses; registry configured (cites-resolve ON)\n`);
} catch (err) {
  console.error("  ✗ folio/schema/references.ts DOES NOT PARSE — every citation "
    + "in the paper is unresolvable until this is fixed:");
  console.error(`    ${err instanceof Error ? err.message : String(err)}`);
  process.exit(1);
}

/**
 * The committed `references.bib` must be what `references.ts` generates.
 *
 * The paper PDF copies the root `references.bib`, so a stale copy turns every
 * new reference into an undefined citation. On 2026-12-01 the PDF refused to
 * publish for exactly that reason (#10693): three cited keys were absent from
 * the committed bib. It could not be regenerated, because parallel sessions had
 * written colliding ledger positions into the bib attestation store, and the
 * platform loader refuses a store with duplicate positions. Nothing here noticed
 * either fact, because `check-references-bib.ts` was not run by any gate.
 *
 * So check both: positions first (its message names the repair command), then
 * bib drift (exit 0 current, 1 drift, 2 could not regenerate).
 */
{
  const run = (cmd: string[]) => {
    const p = Bun.spawnSync(cmd, { cwd: resolve(import.meta.dir, ".."), stdout: "pipe", stderr: "pipe" });
    return { code: p.exitCode ?? 2, out: (p.stdout.toString() + p.stderr.toString()).trim() };
  };
  const pos = run(["python3", "-I", "scripts/repair-bib-attestation-positions.py"]);
  if (pos.code !== 0) {
    console.error("  ✗ bib attestation store has duplicate ledger positions (references.bib cannot be regenerated):");
    console.error(pos.out.split("\n").map((l) => `    ${l}`).join("\n"));
    process.exit(1);
  }
  const bibSync = run(["bun", "run", "scripts/check-references-bib.ts"]);
  if (bibSync.code !== 0) {
    // Align with scripts/paper-preflight.sh lines 84-90 (owner ruling 2026-12-19:
    // "Biblio is not supposed to be merge gate. Only qa") so content validation
    // still executes on main when references.bib carries a queued bib-sync diff.
    const strictBib = args.includes("--strict-bib");
    const icon = strictBib ? "✗" : "⚠";
    console.warn(`  ${icon} references.bib drifts from folio/schema/references.ts (QA warning${strictBib ? "; --strict-bib set" : ", not a gate"}):`);
    console.warn(bibSync.out.split("\n").map((l) => `    ${l}`).join("\n"));
    console.warn("    fix: bun run scripts/check-references-bib.ts --write\n");
    if (strictBib) process.exit(1);
  } else {
    console.log("  references.bib: in sync with references.ts; attestation positions unique\n");
  }
}

const result = await validateObjects(dir, { strict });

/**
 * `defterm-forward-ref` does not apply to the standard-term glossary (issue #11033).
 *
 * The platform rule exempts definitions in a chapter directory named
 * `glossary`, because a glossary is back matter. qou's glossary is in the
 * notation annex (`notation/`), so the rule does not see that exemption. The
 * 84 entries for standard terms (ring, group, matrix, knot, ...) would then
 * flag every use of those words before the annex: about 4,900 warnings that
 * say nothing about the exposition. Owner, 2026-12-03, via the merge thread:
 * fix the warnings first, in qou config where possible.
 *
 * Exempt: the standard terms listed under `terms` in glossary-lean-links.json,
 * and every entry that links an external knowledge graph under `links`. Terms
 * the paper introduces (aether, brane, ...) still warn, as before.
 */
{
  const links = await Bun.file(resolve(import.meta.dir, "../folio/meqou-foundations/glossary-lean-links.json")).json();
  const exempt = new Set<string>((links.terms ?? []).map((t: { slug: string }) => `glossary-${t.slug}`));
  // Owner, 2026-12-03: "the qou knowledge graph depends on the little Fred
  // fork mathlib4 knowledge graph. Then that general rule applies for
  // anytime." The dependency is declared in qou.json `externalGraphs`; every
  // term a declared termLinks file links into that graph is exempt. The same
  // rule is in the platform (litlfred/cat-harness-tools#2605); this copy
  // stays until qou's platform pin includes it.
  const decl = await Bun.file(resolve(import.meta.dir, "../qou.json")).json();
  for (const g of (decl.externalGraphs ?? []) as { termLinks?: { path: string; sources: string[] }[] }[]) {
    for (const tl of g.termLinks ?? []) {
      const f = Bun.file(resolve(import.meta.dir, "..", tl.path));
      if (!(await f.exists())) continue;
      const tlinks = (await f.json()).links ?? {};
      for (const [slug, l] of Object.entries(tlinks) as [string, { source?: string; decl?: string | null }][]) {
        if (l.decl && l.source && tl.sources.includes(l.source)) exempt.add(`glossary-${slug}`);
      }
    }
  }
  const rx = /^defterm-forward-ref: (?:"[^"]*" is used before (\S+) defines it|:refterm\[[^\]]*\] points forward to (\S+), which)/;
  const before = result.issues.length;
  result.issues = result.issues.filter((i) => {
    const m = i.level === "warning" ? rx.exec(i.message) : null;
    return !(m && exempt.has((m[1] ?? m[2]).replace(/,$/, "")));
  });
  const dropped = before - result.issues.length;
  if (dropped) console.log(`  defterm-forward-ref: ${dropped} warning(s) on standard or externally linked glossary terms not shown (issue #11033)\n`);
}

// Run subject-matter audience + negative-voice + audit-update warning pass on `dir` (Bean qou-nvqa).
const narrativeFiles: string[] = [];
walkNarrativeMarkdowns(dir, narrativeFiles);
for (const nf of narrativeFiles) {
  for (const h of scanNarrativeBlock(nf)) {
    const level = h.result === "fail" ? "error" : "warning";
    if (level === "error") result.valid = false;
    result.issues.push({
      level,
      block: nf.split("/").pop()?.replace(/\.md$/, "") ?? nf,
      file: `${nf}:${h.line}`,
      message: `[${h.criterion}:${h.sub} (${h.audience.join("+")})] ${h.text}`,
    });
  }
}

for (const issue of result.issues) {
  const icon = issue.level === "error" ? "✗" : issue.level === "warning" ? "⚠" : "ℹ";
  const file = issue.file ? ` (${issue.file})` : "";
  console.log(`  ${icon} [${issue.block}]${file}: ${issue.message}`);
}

console.log(`\n${result.valid ? "✓ Valid" : "✗ Invalid"} — ${result.issues.length} issue(s)`);
process.exit(result.valid ? 0 : 1);
