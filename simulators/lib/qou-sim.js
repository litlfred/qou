/*
 * qou-sim.js — the contract between a simulator page and the paper.
 *
 * Load it in <head> of any page under simulators/ (classic script, after
 * figure-provenance.js). The page then calls, once it has drawn:
 *
 *   QouSim.register({
 *     ref: "sim:facet-split-net",          // the sim: block in the KG
 *     title: "Facet split net",
 *     figure: "#snet",                     // default element to export (svg or canvas)
 *     engine: "qou-mesh 0.3.0",            // optional: what computed it
 *     getParams: () => ({...}),            // the current parameters
 *     getData: () => ({...}),              // optional: the computed values drawn
 *     mirrors: ["crates/qou-mesh"],        // optional: Rust/Python computing the same
 *   });
 *   QouSim.ready();
 *
 * What the page gets:
 *   QouSim.params      URL query parameters (strings), the same names the
 *                      sim: block's views use and the viewer's simUrl() sends.
 *   QouSim.seed        integer from ?seed=, or null; QouSim.rng() is a seeded
 *                      PRNG (mulberry32) for pages that need randomness.
 *   QouSim.embed       true under ?embed=1: elements marked data-qou-chrome are
 *                      hidden, so an embedded panel shows only the figure.
 *   an "Export figure" button that downloads the figure and its provenance
 *   record (qou-figure-provenance/v1), hashed in the browser.
 *
 * What the host (a paper page, the viewer overlay, the headless generator)
 * gets, by postMessage to the iframe or by calling window.QouSim directly:
 *   {type: "qou-sim-ready", meta}                        page -> host
 *   {type: "qou-sim-export", id, select?} -> {type: "qou-sim-figure", id, figure, record}
 *   {type: "qou-sim-data", id}             -> {type: "qou-sim-data", id, params, data}
 *
 * getData returns plain JSON (numbers, exact "p/q" strings, arrays): the values
 * the figure draws, so a host can use them without reading pixels. Full API:
 * simulators/README.md; types: simulators/lib/qou-sim.d.ts.
 */
(function () {
  const qs = new URLSearchParams(location.search);
  const params = Object.fromEntries(qs.entries());
  const seed = qs.has("seed") && /^-?\d+$/.test(qs.get("seed")) ? Number(qs.get("seed")) : null;
  const embed = qs.get("embed") === "1";
  let meta = null;
  let isReady = false;

  if (qs.get("theme")) document.documentElement.dataset.theme = qs.get("theme");
  if (embed) {
    document.documentElement.classList.add("qou-embed");
    const css = document.createElement("style");
    css.textContent = ".qou-embed [data-qou-chrome]{display:none!important}.qou-embed #qou-sim-export{display:none}";
    document.head.appendChild(css);
  }

  function mulberry32(a) {
    return function () {
      a |= 0; a = (a + 0x6d2b79f5) | 0;
      let t = Math.imul(a ^ (a >>> 15), 1 | a);
      t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
      return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
    };
  }

  // Properties that carry meaning in a drawing. Inlined so an exported SVG
  // keeps its colours without the page's CSS variables.
  const SVG_PROPS = ["fill", "fill-opacity", "stroke", "stroke-width", "stroke-dasharray",
    "stroke-opacity", "stroke-linecap", "stroke-linejoin", "opacity", "font-family",
    "font-size", "font-weight", "font-style", "text-anchor", "dominant-baseline", "visibility"];

  function serializeSvg(svg) {
    const clone = svg.cloneNode(true);
    const src = svg.querySelectorAll("*");
    const dst = clone.querySelectorAll("*");
    const inline = (from, to) => {
      const cs = getComputedStyle(from);
      for (const p of SVG_PROPS) {
        const v = cs.getPropertyValue(p);
        if (v) to.setAttribute(p, v);
      }
      to.removeAttribute("class");
      to.removeAttribute("data-tip");
    };
    inline(svg, clone);
    src.forEach((el, i) => inline(el, dst[i]));
    clone.setAttribute("xmlns", "http://www.w3.org/2000/svg");
    if (!clone.getAttribute("viewBox")) {
      const b = svg.getBoundingClientRect();
      clone.setAttribute("viewBox", `0 0 ${b.width} ${b.height}`);
    }
    const bg = getComputedStyle(svg.closest(".panel") || document.body).backgroundColor;
    if (bg && bg !== "rgba(0, 0, 0, 0)") {
      const vb = clone.getAttribute("viewBox").split(/[\s,]+/).map(Number);
      const r = document.createElementNS("http://www.w3.org/2000/svg", "rect");
      r.setAttribute("x", vb[0]); r.setAttribute("y", vb[1]);
      r.setAttribute("width", vb[2]); r.setAttribute("height", vb[3]); r.setAttribute("fill", bg);
      clone.insertBefore(r, clone.firstChild);
    }
    return '<?xml version="1.0" encoding="UTF-8"?>\n' + new XMLSerializer().serializeToString(clone) + "\n";
  }

  /** Export one element: {mime, encoding: "utf8"|"base64", data}. */
  function exportElement(select) {
    const sel = select || (meta && meta.figure);
    let el = sel ? document.querySelector(sel) : null;
    if (el && el.tagName !== "svg" && el.tagName !== "CANVAS") el = el.querySelector("svg, canvas");
    if (!el) throw new Error(`QouSim: no svg or canvas matches ${sel}`);
    if (el.tagName === "CANVAS") {
      return { mime: "image/png", encoding: "base64", data: el.toDataURL("image/png").split(",")[1] };
    }
    return { mime: "image/svg+xml", encoding: "utf8", data: serializeSvg(el) };
  }

  async function sha256(bytes) {
    const h = await crypto.subtle.digest("SHA-256", bytes);
    return Array.from(new Uint8Array(h)).map((b) => b.toString(16).padStart(2, "0")).join("");
  }
  function bytesOf(fig) {
    if (fig.encoding === "utf8") return new TextEncoder().encode(fig.data);
    const bin = atob(fig.data); const u = new Uint8Array(bin.length);
    for (let i = 0; i < bin.length; i++) u[i] = bin.charCodeAt(i);
    return u;
  }

  /** A provenance record for what is on screen now (browser side: no git). */
  async function record(fig, id, select) {
    const P = window.QouFigureProvenance;
    const path = location.pathname.replace(/^.*?(simulators\/)/, "$1");
    let pageSha = null;
    try { pageSha = await sha256(await (await fetch(location.pathname)).arrayBuffer()); } catch (_) {}
    const p = meta && meta.getParams ? meta.getParams() : { ...params };
    delete p.embed; delete p.theme; delete p.seed;
    const ext = fig.mime === "image/png" ? "png" : "svg";
    const rid = id || `fig:${(meta && meta.ref || "sim").replace(/^sim:/, "")}-export`;
    return {
      $schema: P ? P.SCHEMA : "qou-figure-provenance/v1",
      "@context": P ? P.CONTEXT : undefined,
      id: rid,
      type: "prov:Entity",
      title: (meta && meta.title) || document.title,
      generator: {
        kind: "simulator", ref: meta && meta.ref, title: (meta && meta.title) || document.title,
        path, commit: null, sha256: pageSha, engine: (meta && meta.engine) || null,
      },
      view: null, // a named sim: view is a KG fact; the generator fills it from the record
      params: p,
      seed,
      select: select || (meta && meta.figure) || null,
      theme: document.documentElement.dataset.theme || "light",
      lean: (meta && meta.lean) || [],
      uses: (meta && meta.uses) || [],
      empiricalInputs: !!(meta && meta.empiricalInputs),
      output: { path: `figures/${rid.replace(/^fig:/, "")}.${ext}`, mime: fig.mime, sha256: await sha256(bytesOf(fig)) },
      generatedAt: new Date().toISOString(),
      generatedBy: "browser export (simulators/lib/qou-sim.js); commit is filled in by scripts/figure-from-simulator.mjs",
    };
  }

  function download(name, blob) {
    const a = document.createElement("a");
    a.href = URL.createObjectURL(blob); a.download = name;
    document.body.appendChild(a); a.click(); a.remove();
    setTimeout(() => URL.revokeObjectURL(a.href), 1000);
  }

  async function exportAndDownload() {
    const fig = exportElement();
    const rec = await record(fig);
    const base = rec.id.replace(/^fig:/, "");
    download(`${base}.${fig.mime === "image/png" ? "png" : "svg"}`, new Blob([bytesOf(fig)], { type: fig.mime }));
    download(`${base}.provenance.json`, new Blob([JSON.stringify(rec, null, 2) + "\n"], { type: "application/json" }));
  }

  function addButton() {
    if (document.getElementById("qou-sim-export")) return;
    const b = document.createElement("button");
    b.id = "qou-sim-export";
    b.type = "button";
    b.textContent = "Export figure";
    b.title = "Download the current figure and its provenance record (Generated with: ...)";
    b.style.cssText = "position:fixed;right:12px;bottom:12px;z-index:50;font:13px system-ui,sans-serif;padding:6px 10px;border-radius:6px;border:1px solid #8888;background:#fff;color:#111;cursor:pointer";
    b.onclick = () => exportAndDownload().catch((e) => alert(e.message));
    document.body.appendChild(b);
  }

  /** The page's current parameters and computed values (getData), as JSON. */
  function data() {
    const p = meta && meta.getParams ? meta.getParams() : { ...params };
    delete p.embed; delete p.theme;
    return { ref: meta && meta.ref, params: p, seed, data: meta && meta.getData ? meta.getData() : null };
  }

  window.addEventListener("message", async (e) => {
    const d = e.data || {};
    if (d.type === "qou-sim-data") {
      try {
        e.source && e.source.postMessage({ type: "qou-sim-data", id: d.id, ...data() }, "*");
      } catch (err) {
        e.source && e.source.postMessage({ type: "qou-sim-data", id: d.id, error: String(err.message || err) }, "*");
      }
      return;
    }
    if (d.type !== "qou-sim-export") return;
    try {
      const fig = exportElement(d.select);
      const rec = await record(fig, d.id, d.select);
      e.source && e.source.postMessage({ type: "qou-sim-figure", id: d.id, figure: fig, record: rec }, "*");
    } catch (err) {
      e.source && e.source.postMessage({ type: "qou-sim-figure", id: d.id, error: String(err.message || err) }, "*");
    }
  });

  window.QouSim = {
    params, seed, embed,
    rng: () => mulberry32(seed == null ? 0x9e3779b9 : seed),
    register(m) { meta = m; },
    ready() {
      isReady = true;
      document.documentElement.dataset.qouSimReady = "1";
      if (!embed) (document.body ? addButton() : addEventListener("DOMContentLoaded", addButton));
      if (window.parent !== window) window.parent.postMessage({ type: "qou-sim-ready", meta: meta && { ref: meta.ref, title: meta.title, figure: meta.figure } }, "*");
    },
    isReady: () => isReady,
    meta: () => meta,
    exportElement, record, data,
  };
})();
