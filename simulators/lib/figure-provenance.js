/*
 * figure-provenance.js — the one formatter for a figure provenance record
 * (schema `qou-figure-provenance/v1`, typology `typologies/figure-provenance.json`).
 *
 * Shared by the browser runtime (simulators/lib/qou-sim.js, the "Export figure"
 * button), the headless generator (scripts/figure-from-simulator.mjs), the
 * paper caption helper (folio/schema/figure-provenance.ts) and the checker
 * (scripts/check-figure-provenance.py mirrors `generatedWith`), so the
 * "Generated with: ..." line reads the same wherever it is printed.
 *
 * A classic <script> sets globalThis.QouFigureProvenance. In Node or Bun this
 * repo is "type": "module", so `await import(".../figure-provenance.js")` and
 * read globalThis.QouFigureProvenance (module.exports is used only where the
 * file is loaded as CommonJS).
 */
(function (root, factory) {
  const api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  root.QouFigureProvenance = api;
})(typeof globalThis !== "undefined" ? globalThis : this, function () {
  const SCHEMA = "qou-figure-provenance/v1";

  /** JSON-LD context: W3C PROV-O for the generation, schema.org for the software. */
  const CONTEXT = {
    prov: "http://www.w3.org/ns/prov#",
    schema: "https://schema.org/",
    qou: "https://litlfred.github.io/qou/vocab#",
    id: "@id",
    type: "@type",
    title: "schema:name",
    output: "prov:value",
    generator: "prov:wasAttributedTo",
    params: "qou:parameters",
    seed: "qou:seed",
    lean: "qou:leanDeclaration",
    uses: "prov:wasDerivedFrom",
    generatedAt: { "@id": "prov:generatedAtTime", "@type": "http://www.w3.org/2001/XMLSchema#dateTime" },
    generatedBy: "prov:wasGeneratedBy",
  };

  function fmtValue(v) {
    if (typeof v === "boolean") return v ? "on" : "off";
    return String(v);
  }

  function paramList(params) {
    return Object.keys(params || {})
      .sort()
      .map((k) => `${k} = ${fmtValue(params[k])}`)
      .join(", ");
  }

  /**
   * The citation line. Example:
   *   Generated with: Facet split net (sim:facet-split-net), view net-depth-2,
   *   depth = 2, q = 1.1; simulators/facet_split_net.html at 1a2b3c4,
   *   seed none; output sha256 0123abcd; 2026-12-03.
   */
  function generatedWith(rec) {
    const g = rec.generator || {};
    const name = g.title || g.path || g.ref || "unknown tool";
    const ref = g.ref && g.ref !== name ? ` (${g.ref})` : "";
    const parts = [`Generated with: ${name}${ref}`];
    const head = [];
    if (rec.view) head.push(`view ${rec.view}`);
    const pl = paramList(rec.params);
    if (pl) head.push(pl);
    if (head.length) parts[0] += `, ${head.join(", ")}`;
    const where = [g.path || g.ref];
    if (g.commit) where.push(`at ${String(g.commit).slice(0, 7)}`);
    if (g.engine) where.push(`(${g.engine})`);
    parts.push(where.filter(Boolean).join(" "));
    parts.push(rec.seed == null ? "no random seed" : `seed ${rec.seed}`);
    if (rec.output && rec.output.sha256) parts.push(`output sha256 ${rec.output.sha256.slice(0, 12)}`);
    if (rec.generatedAt) parts.push(String(rec.generatedAt).slice(0, 10));
    return parts.join("; ") + ".";
  }

  /** The page URL that reproduces the figure (relative to the repository root). */
  function sceneUrl(rec, extra) {
    const g = rec.generator || {};
    const qs = new URLSearchParams();
    for (const k of Object.keys(rec.params || {}).sort()) {
      const v = rec.params[k];
      qs.set(k, typeof v === "boolean" ? (v ? "1" : "0") : String(v));
    }
    if (rec.seed != null) qs.set("seed", String(rec.seed));
    for (const [k, v] of Object.entries(extra || {})) qs.set(k, String(v));
    const s = qs.toString();
    return s ? `${g.path}?${s}` : g.path;
  }

  /** Field-level check shared by every consumer. Returns a list of problems. */
  function validate(rec) {
    const out = [];
    const need = (cond, msg) => { if (!cond) out.push(msg); };
    need(rec && rec.$schema === SCHEMA, `$schema must be ${SCHEMA}`);
    if (!rec) return out;
    need(typeof rec.id === "string" && /^fig:[a-z0-9][a-z0-9-]*$/.test(rec.id), "id must be fig:<kebab>");
    const g = rec.generator || {};
    need(g.kind === "simulator" || g.kind === "script", "generator.kind must be simulator or script");
    need(typeof g.path === "string" && g.path.length > 0, "generator.path is required");
    if (g.kind === "simulator") need(typeof g.ref === "string" && g.ref.startsWith("sim:"), "a simulator generator names its sim: block in generator.ref");
    need(rec.params && typeof rec.params === "object", "params is required (may be {})");
    need(rec.seed === null || Number.isInteger(rec.seed), "seed is an integer or null");
    need(Array.isArray(rec.lean), "lean is a list of package-qualified refs (may be [])");
    (rec.lean || []).forEach((r) => need(/^[a-z0-9]+:[A-Za-z_][\w.']*$/.test(r), `lean ref ${r} is not <package>:<Decl.Path>`));
    need(typeof rec.empiricalInputs === "boolean", "empiricalInputs must say whether a measured value entered the figure");
    const o = rec.output || {};
    need(typeof o.path === "string", "output.path is required");
    return out;
  }

  return { SCHEMA, CONTEXT, generatedWith, sceneUrl, paramList, validate };
});
