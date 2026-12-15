/*
 * headless.mjs — drive the simulator pages from Node, with no window on screen.
 *
 *   import { openSimulators } from "./simulators/lib/headless.mjs";
 *   const sims = await openSimulators();             // serves the repo, starts Chromium
 *   const fig = await sims.render({ path: "simulators/facet_split_net.html",
 *                                   params: { view: "net", depth: 2, centre: "qbary", q: 1.1 } });
 *   // fig.bytes (svg or png), fig.mime, fig.engine, fig.files (every repo file the page loaded)
 *   const d = await sims.data({ path: "simulators/qou_ring_mesh.html", params: { scene: "bring" } });
 *   // d.params, d.data: what the page's QouSim.register({getData}) returns
 *   await sims.close();
 *
 * A request is the request half of a figure provenance record (or the record
 * itself): {path | generator.path, params, seed, select, theme, viewport, pdf}.
 * Pages load with ?embed=1, so their controls are hidden, and any request to a
 * host other than the local server is blocked, so the output never depends on
 * a CDN. scripts/figure-from-simulator.mjs is built on this module.
 *
 * Needs Playwright with a Chromium (`require("playwright")`).
 */
import { createServer } from "node:http";
import { readFile } from "node:fs/promises";
import { extname, resolve, relative, join } from "node:path";
import { fileURLToPath } from "node:url";

/** The repository root: two levels above this file. */
export const ROOT = resolve(fileURLToPath(new URL("../..", import.meta.url)));

await import(join(ROOT, "simulators/lib/figure-provenance.js"));
const P = globalThis.QouFigureProvenance;

const MIME = { ".html": "text/html", ".js": "text/javascript", ".mjs": "text/javascript",
  ".wasm": "application/wasm", ".json": "application/json", ".css": "text/css",
  ".svg": "image/svg+xml", ".png": "image/png" };

/** Serve `root` on 127.0.0.1; `loaded` collects every file a page fetched. */
export function serve(root = ROOT) {
  const loaded = new Set();
  const srv = createServer(async (req, res) => {
    const path = decodeURIComponent(new URL(req.url, "http://x").pathname).replace(/^\/+/, "");
    const abs = resolve(root, path);
    if (!abs.startsWith(root + "/")) { res.writeHead(403).end(); return; }
    try {
      const body = await readFile(abs);
      loaded.add(relative(root, abs));
      res.writeHead(200, { "content-type": MIME[extname(abs)] || "application/octet-stream" }).end(body);
    } catch { res.writeHead(404).end(); }
  });
  return new Promise((ok) => srv.listen(0, "127.0.0.1", () => ok({ srv, loaded, port: srv.address().port })));
}

const asRecord = (req) => (req.generator ? req : { generator: { path: req.path }, ...req });

/**
 * Open a server and a browser. Returns {render, data, open, close, browser, port}.
 * Pass `browser` to reuse one you launched; `root` to serve another checkout.
 */
export async function openSimulators({ root = ROOT, browser } = {}) {
  const own = !browser;
  if (own) {
    const { chromium } = await import("playwright");
    browser = await chromium.launch();
  }
  const { srv, loaded, port } = await serve(root);

  /** A page at the request's scene, after it called QouSim.ready(). Close it when done. */
  async function open(req) {
    const rec = asRecord(req);
    const page = await browser.newPage({ viewport: { width: rec.viewport?.width ?? 1200, height: rec.viewport?.height ?? 900 } });
    await page.route(/^https?:\/\/(?!127\.0\.0\.1)/, (r) => r.abort());
    const errors = [];
    page.on("pageerror", (e) => errors.push(String(e)));
    const url = `http://127.0.0.1:${port}/` + P.sceneUrl(rec, { embed: 1, theme: rec.theme || "light" });
    await page.goto(url);
    try {
      await page.waitForFunction(() => window.QouSim && window.QouSim.isReady(), null, { timeout: rec.timeout ?? 30000 });
    } catch {
      await page.close();
      throw new Error(`${rec.id || rec.generator.path}: page never called QouSim.ready() (${errors.join("; ") || "no page error"})`);
    }
    return page;
  }

  /** The figure: {bytes, mime, engine, pdf, files}. */
  async function render(req) {
    const rec = asRecord(req);
    loaded.clear();
    const page = await open(rec);
    const m = await page.evaluate(() => { const x = window.QouSim.meta() || {}; return { figure: x.figure || null, capture: x.capture || null, engine: x.engine || null }; });
    const sel = rec.select || m.figure;
    let out;
    if (m.capture === "screenshot" && sel === m.figure) {
      // An HTML figure (a table of tiles, say): the element's pixels, as PNG.
      const png = await page.locator(sel).first().screenshot({ animations: "disabled" });
      out = { fig: { mime: "image/png", encoding: "base64", data: png.toString("base64") }, engine: m.engine };
    } else {
      out = await page.evaluate((s) => ({ fig: window.QouSim.exportElement(s), engine: (window.QouSim.meta() || {}).engine || null }), rec.select || null);
    }
    await page.close();
    let pdf = null;
    if (rec.pdf && out.fig.mime === "image/svg+xml") {
      const svgPage = await browser.newPage();
      await svgPage.setContent(`<html><body style="margin:0">${out.fig.data.replace(/^<\?xml[^>]*>\s*/, "")}</body></html>`);
      const box = await svgPage.evaluate(() => { const b = document.querySelector("svg").getBoundingClientRect(); return [Math.ceil(b.width), Math.ceil(b.height)]; });
      pdf = await svgPage.pdf({ width: `${box[0]}px`, height: `${box[1]}px`, printBackground: true, pageRanges: "1" });
      await svgPage.close();
    }
    const bytes = out.fig.encoding === "utf8" ? Buffer.from(out.fig.data, "utf8") : Buffer.from(out.fig.data, "base64");
    return { bytes, mime: out.fig.mime, engine: out.engine, pdf, files: [...loaded].sort() };
  }

  /** The page's parameters and computed values: {ref, params, seed, data}. */
  async function data(req) {
    const page = await open(req);
    try { return await page.evaluate(() => window.QouSim.data()); } finally { await page.close(); }
  }

  async function close() {
    if (own) await browser.close();
    srv.close();
  }

  return { render, data, open, close, browser, port, loaded };
}
