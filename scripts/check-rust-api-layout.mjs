#!/usr/bin/env node
// Layout check for the published Rust API pages (hub + every crate's index).
//
//   node scripts/check-rust-api-layout.mjs <site-root> [--shots DIR]
//
// <site-root> is a directory holding the published tree (gh-pages layout:
// assets/, en/rust-api/...). It is served on a local port and each page is
// opened at desktop (1280) and phone (390) width, in light and dark scheme.
// A page fails when:
//   - the page scrolls sideways (scrollWidth > viewport width);
//   - the first heading has less than 8px gap from the site rail (desktop);
//   - on a crate page, rustdoc's <main> wraps below its sidebar (desktop).
// Exit 1 on any failure. Needs Playwright with a Chromium build.
import { createServer } from "node:http";
import { readFile, readdir, stat, mkdir } from "node:fs/promises";
import { join, extname, normalize } from "node:path";
import { createRequire } from "node:module";

const require = createRequire(import.meta.url);
const { chromium } = require("playwright");

const args = process.argv.slice(2);
const root = args[0];
const shotsAt = args.indexOf("--shots");
const shots = shotsAt >= 0 ? args[shotsAt + 1] : null;
if (!root) {
  console.error("usage: check-rust-api-layout.mjs <site-root> [--shots DIR]");
  process.exit(2);
}

const TYPES = { ".html": "text/html", ".css": "text/css", ".js": "text/javascript",
  ".json": "application/json", ".svg": "image/svg+xml", ".woff2": "font/woff2", ".png": "image/png" };
const server = createServer(async (req, res) => {
  let p = normalize(decodeURIComponent(req.url.split("?")[0])).replace(/^(\.\.[/\\])+/, "");
  let f = join(root, p);
  try {
    if ((await stat(f)).isDirectory()) f = join(f, "index.html");
    res.writeHead(200, { "content-type": TYPES[extname(f)] || "application/octet-stream" });
    res.end(await readFile(f));
  } catch { res.writeHead(404); res.end(); }
});
await new Promise((r) => server.listen(0, "127.0.0.1", r));
const base = `http://127.0.0.1:${server.address().port}`;

const hub = "en/rust-api/index.html";
const pages = [hub];
for (const d of await readdir(join(root, "en/rust-api"))) {
  try { await stat(join(root, "en/rust-api", d, "index.html")); pages.push(`en/rust-api/${d}/index.html`); } catch {}
}
if (shots) await mkdir(shots, { recursive: true });

const browser = await chromium.launch();
const failures = [];
for (const page of pages) {
  for (const [width, label] of [[1280, "desktop"], [390, "phone"]]) {
    for (const scheme of ["light", "dark"]) {
      const p = await browser.newPage({ viewport: { width, height: 800 } });
      await p.addInitScript((s) => { try { localStorage.setItem("fa-color-scheme", s); } catch {} }, scheme);
      await p.goto(`${base}/${page}`);
      await p.waitForTimeout(800);
      const m = await p.evaluate(() => {
        const h = document.querySelector("main h1, h1");
        const nav = document.querySelector("nav.fa-nav");
        const main = document.querySelector("body.rustdoc > main");
        const side = document.querySelector("body.rustdoc > .sidebar");
        return {
          scroll: document.documentElement.scrollWidth, vw: innerWidth,
          h1x: h ? h.getBoundingClientRect().left : null,
          rail: nav ? nav.getBoundingClientRect().right : 0,
          mainY: main ? main.getBoundingClientRect().top : null,
          sideBottom: side ? side.getBoundingClientRect().bottom : null,
        };
      });
      const where = `${page} ${label} ${scheme}`;
      if (m.scroll > m.vw + 1) failures.push(`${where}: page scrolls sideways (${m.scroll} > ${m.vw})`);
      if (label === "desktop" && m.h1x !== null && m.h1x - m.rail < 8)
        failures.push(`${where}: heading ${Math.round(m.h1x - m.rail)}px from the rail (need >= 8)`);
      if (label === "desktop" && m.mainY !== null && m.sideBottom !== null && m.mainY >= m.sideBottom - 1)
        failures.push(`${where}: rustdoc <main> wrapped below the sidebar (top ${Math.round(m.mainY)})`);
      if (shots && (page === hub || page.includes("gs_basis")))
        await p.screenshot({ path: join(shots, `${page.split("/").slice(-2, -1)[0]}-${label}-${scheme}.png`) });
      await p.close();
    }
  }
}
await browser.close();
server.close();
console.log(`check-rust-api-layout: ${pages.length} page(s), ${failures.length} failure(s)`);
for (const f of failures) console.log("  FAIL " + f);
process.exit(failures.length ? 1 : 0);
