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
 * Only the simulator half is automated here. A figure from a script
 * (generator.kind "script") carries the same record, filled by that script;
 * scripts/check-figure-provenance.ts checks both kinds.
 */
import { createServer } from "node:http";
import { readFile, writeFile, readdir } from "node:fs/promises";
import { createHash } from "node:crypto";
import { execFileSync } from "node:child_process";
import { join, extname, resolve, relative } from "node:path";
import { chromium } from "playwright";

const ROOT = resolve(new URL("..", import.meta.url).pathname);
await import(join(ROOT, "simulators/lib/figure-provenance.js"));
const P = globalThis.QouFigureProvenance;

const MIME = { ".html": "text/html", ".js": "text/javascript", ".mjs": "text/javascript",
  ".wasm": "application/wasm", ".json": "application/json", ".css": "text/css",
  ".svg": "image/svg+xml", ".png": "image/png" };

const sha256 = (b) => createHash("sha256").update(b).digest("hex");
const git = (...a) => execFileSync("git", a, { cwd: ROOT, encoding: "utf8" }).trim();

function serve() {
  const loaded = new Set();
  const srv = createServer(async (req, res) => {
    const path = decodeURIComponent(new URL(req.url, "http://x").pathname).replace(/^\/+/, "");
    const abs = resolve(ROOT, path);
    if (!abs.startsWith(ROOT + "/")) { res.writeHead(403).end(); return; }
    try {
      const body = await readFile(abs);
      loaded.add(relative(ROOT, abs));
      res.writeHead(200, { "content-type": MIME[extname(abs)] || "application/octet-stream" }).end(body);
    } catch { res.writeHead(404).end(); }
  });
  return new Promise((ok) => srv.listen(0, "127.0.0.1", () => ok({ srv, loaded, port: srv.address().port })));
}

async function render(browser, port, loaded, rec) {
  loaded.clear();
  const page = await browser.newPage({ viewport: { width: rec.viewport?.width ?? 1200, height: rec.viewport?.height ?? 900 } });
  // Fonts from the network would make the output depend on a CDN; block them.
  await page.route(/^https?:\/\/(?!127\.0\.0\.1)/, (r) => r.abort());
  const errors = [];
  page.on("pageerror", (e) => errors.push(String(e)));
  const url = `http://127.0.0.1:${port}/` + P.sceneUrl(rec, { embed: 1, theme: rec.theme || "light" });
  await page.goto(url);
  try {
    await page.waitForFunction(() => window.QouSim && window.QouSim.isReady(), null, { timeout: 30000 });
  } catch {
    throw new Error(`${rec.id}: page never called QouSim.ready() (${errors.join("; ") || "no page error"})`);
  }
  const out = await page.evaluate((sel) => {
    const f = window.QouSim.exportElement(sel);
    const m = window.QouSim.meta() || {};
    return { fig: f, engine: m.engine || null };
  }, rec.select || null);
  let pdf = null;
  if (rec.pdf && out.fig.mime === "image/svg+xml") {
    const svgPage = await browser.newPage();
    await svgPage.setContent(`<html><body style="margin:0">${out.fig.data.replace(/^<\?xml[^>]*>\s*/, "")}</body></html>`);
    const box = await svgPage.evaluate(() => { const b = document.querySelector("svg").getBoundingClientRect(); return [Math.ceil(b.width), Math.ceil(b.height)]; });
    pdf = await svgPage.pdf({ width: `${box[0]}px`, height: `${box[1]}px`, printBackground: true, pageRanges: "1" });
    await svgPage.close();
  }
  await page.close();
  const bytes = out.fig.encoding === "utf8" ? Buffer.from(out.fig.data, "utf8") : Buffer.from(out.fig.data, "base64");
  return { bytes, mime: out.fig.mime, engine: out.engine, pdf, files: [...loaded].sort() };
}

async function recordsFrom(args) {
  if (args.length) return args;
  const dir = join(ROOT, "figures");
  return (await readdir(dir)).filter((f) => f.endsWith(".provenance.json")).map((f) => join("figures", f));
}

const argv = process.argv.slice(2);
const check = argv.includes("--check");
const paths = await recordsFrom(argv.filter((a) => !a.startsWith("--")));
const { srv, loaded, port } = await serve();
const browser = await chromium.launch();
let bad = 0;
try {
  for (const p of paths) {
    const rec = JSON.parse(await readFile(join(ROOT, p), "utf8"));
    if (rec.generator?.kind !== "simulator") continue;
    const problems = P.validate(rec).filter((m) => !m.startsWith("output"));
    if (problems.length) { console.error(`${p}: ${problems.join("; ")}`); bad++; continue; }
    const r = await render(browser, port, loaded, rec);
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
  await browser.close();
  srv.close();
}
process.exit(bad ? 1 : 0);
