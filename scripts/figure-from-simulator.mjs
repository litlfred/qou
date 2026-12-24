#!/usr/bin/env node
/**
 * figure-from-simulator.mjs — make a paper figure from a simulator page, and
 * record where it came from.
 *
 *   node scripts/figure-from-simulator.mjs [figures/<id>.provenance.json ...]
 *   node scripts/figure-from-simulator.mjs --check [records ...]
 *
 * With no record named, every figures/*.provenance.json whose generator.kind is
 * "simulator" is processed.
 *
 * A record (schema qou-figure-provenance/v1, typology typologies/figure-provenance.json)
 * is both the request and the receipt. The author writes the request half:
 *   id, title, generator {kind: "simulator", ref: "sim:...", path, title},
 *   view, params, seed, select, theme, lean, uses, empiricalInputs,
 *   output {path}, and optionally pdf: true (an SVG also gets a PDF companion
 *   for pdflatex, which the LaTeX renderer prefers for a .svg file).
 * This script fills the receipt half: generator.commit, generator.files
 * (sha256 of every same-origin file the page loaded: the page, its libraries,
 * any wasm), generator.engine, output.mime, output.sha256, generatedAt,
 * generatedBy, sceneUrl, and generatedWith (the citation line).
 *
 * --check regenerates into memory and compares: the output hash must match the
 * record, and every file in generator.files must still hash the same. Exit 1 on
 * any difference. It writes nothing.
 *
 * The browser side (serve the repository, open the page at the record's scene,
 * export the figure) is simulators/lib/headless.mjs, which outside users can
 * call directly. Only the simulator half is automated here. A figure from a script
 * (generator.kind "script") carries the same record, filled by that script;
 * scripts/check-figure-provenance.ts checks both kinds.
 */
import { readFile, writeFile, readdir } from "node:fs/promises";
import { createHash } from "node:crypto";
import { execFileSync } from "node:child_process";
import { join, resolve } from "node:path";
import { openSimulators } from "../simulators/lib/headless.mjs";

const ROOT = resolve(new URL("..", import.meta.url).pathname);
await import(join(ROOT, "simulators/lib/figure-provenance.js"));
const P = globalThis.QouFigureProvenance;

const sha256 = (b) => createHash("sha256").update(b).digest("hex");
const git = (...a) => execFileSync("git", a, { cwd: ROOT, encoding: "utf8" }).trim();

async function recordsFrom(args) {
  if (args.length) return args;
  const dir = join(ROOT, "figures");
  return (await readdir(dir)).filter((f) => f.endsWith(".provenance.json")).map((f) => join("figures", f));
}

const argv = process.argv.slice(2);
const check = argv.includes("--check");
const paths = await recordsFrom(argv.filter((a) => !a.startsWith("--")));
const sims = await openSimulators({ root: ROOT });
const browser = sims.browser;
let bad = 0;
try {
  for (const p of paths) {
    const rec = JSON.parse(await readFile(join(ROOT, p), "utf8"));
    if (rec.generator?.kind !== "simulator") continue;
    const problems = P.validate(rec).filter((m) => !m.startsWith("output"));
    if (problems.length) { console.error(`${p}: ${problems.join("; ")}`); bad++; continue; }
    const r = await sims.render(rec);
    const files = {};
    for (const f of r.files) files[f] = sha256(await readFile(join(ROOT, f)));
    const outSha = sha256(r.bytes);
    if (check) {
      const diffs = [];
      if (rec.output?.sha256 !== outSha) diffs.push(`output ${String(rec.output?.sha256).slice(0, 12)} -> ${outSha.slice(0, 12)}`);
      for (const [f, h] of Object.entries(rec.generator.files || {})) if (files[f] !== h) diffs.push(`${f} changed`);
      if (diffs.length) { console.error(`${p}: NOT reproduced: ${diffs.join("; ")}`); bad++; }
      else console.log(`${p}: reproduced (${outSha.slice(0, 12)})`);
      continue;
    }
    const sameFiles = JSON.stringify(rec.generator.files || {}) === JSON.stringify(files);
    if (rec.output?.sha256 === outSha && sameFiles && rec.generatedWith) {
      console.log(`${p}: unchanged (${outSha.slice(0, 12)}); record kept`);
      continue;
    }
    await writeFile(join(ROOT, rec.output.path), r.bytes);
    if (r.pdf) {
      rec.output.pdf = rec.output.path.replace(/\.svg$/, ".pdf");
      await writeFile(join(ROOT, rec.output.pdf), r.pdf);
    }
    const dirty = git("status", "--porcelain", "--", ...r.files);
    rec.generator.commit = git("log", "-1", "--format=%H", "--", rec.generator.path) || null;
    rec.generator.uncommittedChanges = dirty ? dirty.split("\n").map((l) => l.trim().replace(/^\S+\s+/, "")) : [];
    rec.generator.files = files;
    rec.generator.engine = r.engine;
    rec.output.mime = r.mime;
    rec.output.sha256 = outSha;
    rec.sceneUrl = P.sceneUrl(rec);
    rec.generatedAt = new Date().toISOString().replace(/\.\d+Z$/, "Z");
    rec.generatedBy = `scripts/figure-from-simulator.mjs (Playwright, Chromium ${browser.version()})`;
    rec.generatedWith = P.generatedWith(rec);
    const ordered = { $schema: rec.$schema, "@context": P.CONTEXT, ...rec };
    await writeFile(join(ROOT, p), JSON.stringify(ordered, null, 2) + "\n");
    console.log(`${p}: wrote ${rec.output.path} (${outSha.slice(0, 12)})${dirty ? " [generator has uncommitted changes: commit first, then regenerate]" : ""}`);
  }
  if (!check) {
    // The list the gallery page (figures/index.html) reads: every record, any generator kind.
    const all = (await readdir(join(ROOT, "figures"))).filter((f) => f.endsWith(".provenance.json")).sort();
    await writeFile(join(ROOT, "figures/index.json"), JSON.stringify({ $schema: "qou-figure-index/v1", records: all }, null, 2) + "\n");
  }
} finally {
  await sims.close();
}
process.exit(bad ? 1 : 0);
