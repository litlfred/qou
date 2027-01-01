#!/usr/bin/env bun
/**
 * Voice-leak diff — which prose leaks does this branch ADD? A warning for the
 * merge queue, never a block (owner card 2026-12-22, "Reword, and warn on new
 * ones").
 *
 *   bun run folio/pipeline/voice-leak-diff.ts [--base origin/main]
 *
 * Reports leak-lean-prose (L1), leak-lean-ident (L2) and leak-person (L3), as
 * `voice-leak-audit.ts` defines them, in the paper's .md files that the branch
 * changes. Counts are compared per file and sub-kind with the merge base, so a
 * leak that was already there is not reported. A new block starts from zero.
 *
 * Always exits 0 when it ran, with or without findings. Exits 2 when it could
 * not compare (unknown base, git failure): the branch is then unchecked.
 *
 * The base text is scanned without the audit's reading-order context, so in
 * the reference-table chapters (glossary, notation, index of definitions) a
 * new leak can be missed when the base has an exempt table row of the same
 * sub-kind.
 */
import { spawnSync } from "node:child_process";
import { audit, discoverPaperDirs, scanText, type LeakClass, type LeakHit } from "./voice-leak-audit";

const CLASSES = new Set<LeakClass>(["L1", "L2", "L3", "L5"]);

/** Hits of `head` beyond the count its sub-kind had in `base`. */
export function added(base: LeakHit[], head: LeakHit[]): LeakHit[] {
  const key = (h: LeakHit) => `${h.cls}:${h.sub}`;
  const failing = (hs: LeakHit[]) => hs.filter((h) => CLASSES.has(h.cls) && !h.advisory);
  const left = new Map<string, number>();
  const seen = new Map<string, number>();
  for (const h of failing(base)) {
    left.set(key(h), (left.get(key(h)) ?? 0) + 1);
    seen.set(`${key(h)}:${h.text}`, (seen.get(`${key(h)}:${h.text}`) ?? 0) + 1);
  }
  // Match equal texts first, so the hits left over are the ones that are really new.
  const rest: LeakHit[] = [];
  for (const h of failing(head)) {
    const t = `${key(h)}:${h.text}`;
    if ((seen.get(t) ?? 0) > 0) {
      seen.set(t, seen.get(t)! - 1);
      left.set(key(h), left.get(key(h))! - 1);
    } else rest.push(h);
  }
  return rest.filter((h) => {
    const n = left.get(key(h)) ?? 0;
    if (n > 0) left.set(key(h), n - 1);
    return n <= 0;
  });
}

function git(...args: string[]): string | undefined {
  const r = spawnSync("git", args, { encoding: "utf8", maxBuffer: 1 << 28 });
  return r.status === 0 ? r.stdout : undefined;
}

if (import.meta.main) {
  const i = process.argv.indexOf("--base");
  const ref = i > 0 ? process.argv[i + 1] : "origin/main";
  const base = ref && git("merge-base", ref, "HEAD")?.trim();
  const paperDirs = discoverPaperDirs();
  const names = base && paperDirs.length
    ? git("diff", "--no-renames", "--name-only", "--diff-filter=d", base, "--", ...paperDirs)
    : "";
  if (!base || names === undefined) {
    console.error(`voice-leak-diff: UNCHECKED, cannot compare with ${ref}`);
    process.exit(2);
  }
  const touched = new Set(names.split("\n").filter((f) => f.endsWith(".md")));
  const touchedDirs = paperDirs.filter((d) => [...touched].some((f) => f.startsWith(`${d}/`)));
  const { reports } = touchedDirs.length ? await audit(touchedDirs, CLASSES) : { reports: [] };
  let n = 0;
  for (const r of reports) {
    if (!touched.has(r.file)) continue;
    const before = git("show", `${base}:${r.file}`);
    for (const h of added(before === undefined ? [] : scanText(before), r.hits)) {
      n++;
      console.log(`NEW  ${r.file}:${h.line}  [${h.cls} ${h.sub}]  ${h.text}`);
    }
  }
  console.log(
    n
      ? `voice-leak-diff: WARNING, ${n} new line(s) contain voice or internal-audit leaks. Restate them in mathematical terms and move Lean/audit notes to the block's .ts authorNotes. This does not block the merge.`
      : `voice-leak-diff: none new in ${touched.size} changed prose file(s)`,
  );
}
