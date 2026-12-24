#!/usr/bin/env node
// site-hydration-qa.mjs — open published pages in headless Chromium and say
// which do not finish loading. Called by scripts/site-render-qa.py (bean
// qou-uirq); not meant to be run on its own, though it can be:
//
//   node scripts/site-hydration-qa.mjs --git-dir DIR --ref REF --pages LIST --out FILE
//
// The pages are served from the gh-pages tree in DIR (git plumbing, no
// checkout, no web server): every request to https://litlfred.github.io/qou/
// is answered from the tree, so the page runs at its real origin and no
// request reaches the published host (which cloud sessions cannot reach).
// Requests elsewhere (a maths CDN, raw.githubusercontent.com) go to the
// network; when one fails, its host is listed under notJudged and not
// counted, because the sandbox may block what a reader's browser would load.
//
// A page has a problem when, once it has settled:
//   - it still shows a visible "Loading…" placeholder (the "loading..." the
//     owner saw on 2026-12-01),
//   - it threw an uncaught error, or
//   - it did not load at all.
// Requests for files the tree does not have are listed beside, per page.
//
// Exit 3 when Playwright cannot be loaded (the caller then records unknown).
import { spawn } from "node:child_process";
import { createRequire } from "node:module";
import { readFileSync, writeFileSync } from "node:fs";

const args = Object.fromEntries(
  process.argv.slice(2).reduce((acc, v, i, all) => (v.startsWith("--") ? [...acc, [v.slice(2), all[i + 1]]] : acc), []),
);
const SITE = "https://litlfred.github.io/qou/";
const SETTLE_MS = Number(process.env.SITE_QA_SETTLE_MS || 20000);

let chromium;
try {
  ({ chromium } = createRequire(import.meta.url)("playwright"));
} catch {
  try {
    ({ chromium } = await import("playwright"));
  } catch {
    console.error("site-hydration-qa: Playwright is not installed here");
    process.exit(3);
  }
}

// One `git cat-file --batch` for every blob the pages ask for.
const cat = spawn("git", ["--git-dir", args["git-dir"], "cat-file", "--batch"], { stdio: ["pipe", "pipe", "inherit"] });
let buf = Buffer.alloc(0);
const waiting = [];
cat.stdout.on("data", (d) => {
  buf = Buffer.concat([buf, d]);
  for (;;) {
    const nl = buf.indexOf(10);
    if (nl < 0 || !waiting.length) return;
    const head = buf.subarray(0, nl).toString();
    if (head.endsWith(" missing")) {
      buf = buf.subarray(nl + 1);
      waiting.shift()(null);
      continue;
    }
    const size = Number(head.split(" ")[2]);
    if (buf.length < nl + 1 + size + 1) return;
    const body = buf.subarray(nl + 1, nl + 1 + size);
    buf = buf.subarray(nl + 2 + size);
    waiting.shift()(Buffer.from(body));
  }
});
let chain = Promise.resolve();
function blob(path) {
  // Serialised: cat-file answers in order.
  const p = chain.then(
    () =>
      new Promise((res) => {
        waiting.push(res);
        cat.stdin.write(`${args.ref}:${path}\n`);
      }),
  );
  chain = p.catch(() => {});
  return p;
}
async function lookup(path) {
  path = decodeURIComponent(path).replace(/^\/+/, "");
  const cands = path === "" || path.endsWith("/") ? [`${path}index.html`] : [path, `${path}/index.html`, `${path}.html`];
  for (const c of cands) {
    if (c.includes("\n")) continue;
    const b = await blob(c);
    if (b) return { path: c, body: b };
  }
  return null;
}
const TYPES = {
  html: "text/html; charset=utf-8", js: "text/javascript", mjs: "text/javascript", css: "text/css",
  json: "application/json", jsonld: "application/ld+json", svg: "image/svg+xml", png: "image/png",
  jpg: "image/jpeg", jpeg: "image/jpeg", gif: "image/gif", webp: "image/webp", woff: "font/woff",
  woff2: "font/woff2", ttf: "font/ttf", pdf: "application/pdf", txt: "text/plain; charset=utf-8",
  md: "text/markdown; charset=utf-8", wasm: "application/wasm", xml: "application/xml",
};

const pages = readFileSync(args.pages, "utf8").split("\n").filter(Boolean);
const browser = await chromium.launch();
const results = [];
const notJudged = new Set();
for (const page of pages) {
  const ctx = await browser.newContext();
  const tab = await ctx.newPage();
  const problems = [];
  const missing = new Set();
  tab.on("pageerror", (e) => problems.push(`uncaught error: ${String(e.message || e).split("\n")[0].slice(0, 160)}`));
  tab.on("requestfailed", (r) => {
    const u = new URL(r.url());
    if (!r.url().startsWith(SITE) && /^https?:$/.test(u.protocol)) notJudged.add(u.host);
  });
  await ctx.route("**/*", async (route) => {
    const url = route.request().url();
    if (!url.startsWith(SITE)) return route.continue();
    const rel = new URL(url).pathname.slice("/qou/".length);
    const hit = await lookup(rel);
    if (!hit) {
      missing.add(`/qou/${rel}`);
      return route.fulfill({ status: 404, body: "not found" });
    }
    const ext = hit.path.split(".").pop().toLowerCase();
    return route.fulfill({ status: 200, body: hit.body, contentType: TYPES[ext] || "application/octet-stream" });
  });
  try {
    await tab.goto(SITE + page.replace(/index\.html$/, ""), { waitUntil: "load", timeout: 60000 });
    await tab.waitForLoadState("networkidle", { timeout: SETTLE_MS }).catch(() => {});
    await tab.waitForTimeout(1500);
    const stuck = await tab.evaluate(() => {
      const out = [];
      const walker = document.createTreeWalker(document.body || document.documentElement, NodeFilter.SHOW_TEXT);
      for (let n = walker.nextNode(); n; n = walker.nextNode()) {
        const t = n.textContent.trim();
        if (!/^Loading\b/i.test(t) || t.length > 120) continue;
        const el = n.parentElement;
        if (!el || el.closest("script,style,noscript,template")) continue;
        const r = el.getBoundingClientRect();
        const cs = getComputedStyle(el);
        if (r.width === 0 || r.height === 0 || cs.visibility === "hidden" || cs.display === "none") continue;
        out.push(t);
      }
      return out;
    });
    for (const t of new Set(stuck)) problems.push(`still shows "${t.slice(0, 80)}"`);
  } catch (e) {
    problems.push(`did not load: ${String(e.message || e).split("\n")[0].slice(0, 160)}`);
  }
  results.push({ page, problems: [...new Set(problems)], missing: [...missing] });
  process.stderr.write(`site-hydration-qa: ${page}: ${problems.length ? problems.length + " problem(s)" : "ok"}\n`);
  await ctx.close();
}
await browser.close();
cat.stdin.end();
writeFileSync(args.out, JSON.stringify({ pages: results, notJudged: [...notJudged].sort() }, null, 2) + "\n");
