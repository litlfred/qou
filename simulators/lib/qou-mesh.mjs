/*
 * qou-mesh.mjs — the qou-mesh engine (crates/qou-mesh, through the wasm build in
 * simulators/pkg-mesh/) with plain JavaScript values in and out.
 *
 *   import { loadQouMesh } from "./lib/qou-mesh.mjs";      // browser or Node/Bun
 *   const qm = await loadQouMesh();
 *   const m = qm.mesh({ modulus: 101, kind: "bring" });
 *   m.resistance(0, 1);   // { residue: 74, exact: "55/84" }
 *   m.free();
 *
 * Every number the engine returns is exact: a residue in Z/N (N one of
 * qm.moduli), or a rational "p/q" string where the engine also keeps the
 * network over the rationals. Nothing here rounds, fits or reads a measured
 * value. The raw wasm-bindgen module stays reachable as qm.raw for anything
 * this wrapper does not cover; its types are in pkg-mesh/qou_mesh_wasm.d.ts.
 *
 * The Python and Rust sides of the same engine: crates/qou-mesh (Rust, the
 * source), and the /en/rust-api/ pages of the site.
 */

const PKG = new URL("../pkg-mesh/", import.meta.url);

let loading = null;

/**
 * Load and initialise the engine once. In a browser the .wasm is fetched next
 * to this file; in Node or Bun it is read from disk. Pass `wasm` (bytes, a URL
 * or a WebAssembly.Module) to load it from elsewhere.
 */
export function loadQouMesh(opts = {}) {
  if (!loading || opts.wasm) loading = init(opts);
  return loading;
}

async function init({ wasm } = {}) {
  const raw = await import(new URL("qou_mesh_wasm.js", PKG).href);
  let source = wasm;
  if (source === undefined && typeof process === "object" && process.versions && process.versions.node) {
    const { readFile } = await import("node:fs/promises");
    source = await readFile(new URL("qou_mesh_wasm_bg.wasm", PKG));
  }
  await raw.default(source === undefined ? undefined : { module_or_path: source });
  return api(raw);
}

/** A residue array from the engine (Uint32Array or BigInt64Array) as numbers. */
const nums = (a) => Array.from(a, Number);

function api(raw) {
  const moduli = nums(raw.qou_mesh_moduli());
  return {
    raw,
    version: raw.qou_mesh_version(),
    /** The rings Z/N the engine offers. 12 is the one non-field. */
    moduli,
    /**
     * A mesh over Z/modulus.
     *   kind "grid"     {cols, rows}
     *        "ribbon"   {tetrahedra}
     *        "complete" {n}
     *        "bring"    {}            (Bring's map graph, 30 vertices)
     *        "slit"     {cols, rows, wall_row, openings}
     *        "aether"   {k, levels, tail}  (fusion graph of V_k on V_0..V_{levels-1},
     *                   with the forced shunt [k+1] - (k+1); tail: the levels past
     *                   the cut Kron-reduced to a shunt hbar_q, k = 1 only)
     * Every kind accepts {weight}. Throws if the modulus is not offered.
     */
    mesh({ modulus, kind, ...params }) {
      if (!moduli.includes(modulus)) throw new RangeError(`modulus ${modulus} not offered; one of ${moduli.join(", ")}`);
      return new Mesh(new raw.MeshEngine(modulus, kind, JSON.stringify(params)));
    },
    /**
     * Run a braid word on `strands` strands. `word` is an array of signed
     * 1-based generator indices ([1, -2] is sigma_1 sigma_2^-1) or the same as
     * a space-separated string. `flip` is the letter to crossing-change (-1:
     * none). `gamma` are circulations (residues mod `modulus`), `q` feeds the
     * Hecke crossing projectors. Returns the engine's JSON report, parsed;
     * throws on {error}.
     */
    braid({ strands, word, flip = -1, modulus = 101, gamma = [], q = 1 }) {
      const w = Array.isArray(word) ? word.join(" ") : String(word);
      const out = JSON.parse(raw.braid_json(strands, w, flip, modulus, BigInt64Array.from(gamma, BigInt), BigInt(q)));
      if (out.error) throw new Error(`braid: ${out.error}`);
      return out;
    },
  };
}

/** A mesh with an amplitude over Z/N. Call free() when done (wasm memory). */
export class Mesh {
  constructor(engine) { this.engine = engine; }
  get modulus() { return this.engine.modulus(); }
  get size() { return this.engine.len(); }
  /** Number of steps taken since the amplitude was last set. */
  get steps() { return Number(this.engine.steps()); }

  /** Neighbour list of each vertex. */
  neighbours() { return JSON.parse(this.engine.neighbours_json()); }
  /** Edges [x, y, weight residue] with x < y. */
  edges() { return JSON.parse(this.engine.edges_json()); }

  /** Set q (reduced mod N). Returns false when q is not a unit. */
  setQ(q) { return this.engine.set_q(BigInt(q)); }
  /** Multiplicative order of q, 0 if q is not a unit. */
  qOrder() { return this.engine.q_order(); }
  /** "pressure", "reemission" or "fieldsum" (relax to the field-sum pressure at nu_q = hbar_q/2). */
  setRule(rule) { this.engine.set_rule(rule); return this; }
  /** Set every amplitude (reduced mod N); resets the step counter. */
  setAmplitude(a) { this.engine.set_amplitude(BigInt64Array.from(a, BigInt)); return this; }
  amplitude() { return nums(this.engine.amplitude()); }
  /** Discrete quantum pressure residues; null where undefined. */
  pressure() { return nums(this.engine.pressure()).map((v) => (v < 0 ? null : v)); }
  /** Advance `count` steps; returns the number taken. */
  step(count = 1) { return this.engine.step(count); }
  /** {preperiod, period} of the orbit, or null if none within `limit` steps. */
  cycle(limit = 20000) {
    const c = nums(this.engine.cycle(limit));
    return c.length ? { preperiod: c[0], period: c[1] } : null;
  }
  /** {dirichlet, twiceSumA2Q}: equal on a symmetric mesh. */
  energyCheck() { const [d, e] = nums(this.engine.energy_check()); return { dirichlet: d, twiceSumA2Q: e }; }

  /** Grounded potential residues for a unit current source -> sink; null when no unit pivot. */
  potential(source, sink) { const p = nums(this.engine.potential(source, sink)); return p.length ? p : null; }
  /** Edge currents [x, y, residue] for that potential. */
  currents(source, sink) { return JSON.parse(this.engine.currents_json(source, sink)); }
  /** Effective resistance: {residue: n|null, exact: "p/q"|null}. */
  resistance(x, y) { return JSON.parse(this.engine.resistance_json(x, y)); }
  /** Foster's theorem: {sum, expected} residues (expected = 2(|V|-1)); null if no Green function. */
  foster() { const f = nums(this.engine.foster()); return f.length ? { sum: f[0], expected: f[1] } : null; }
  /** Kron-eliminate the last vertex (with a shunt or sources: Schur complement and effective charges); false if the pivot is not a unit. */
  kronStep() { return this.engine.kron_step(); }

  // The aether and the field-sum quantum pressure (crates/qou-mesh/src/aether.rs).
  /** Shunt residues (forced aether shunt; plus hbar_q on the last level when the tail is kept). */
  shunt() { return nums(this.engine.shunt()); }
  /** Set the particle sources J of the configuration (reduced mod N). */
  setSources(j) { this.engine.set_sources(BigInt64Array.from(j, BigInt)); return this; }
  sources() { return nums(this.engine.sources()); }
  /** (L + m^2) a for the current amplitude: the sources it would need. */
  impliedSources() { return nums(this.engine.implied_sources()); }
  /** Amplitude := quantum dimensions [n+1] (empty aether). False when q is not a unit. */
  setEmptyAether() { return this.engine.set_empty_aether(); }
  /** Field-sum pressure P = (L + m^2)^-1 J of the configuration; null when no unit-pivot inverse. */
  fieldSum() { const p = nums(this.engine.field_sum()); return p.length ? p : null; }
  /** Amplitude := field-sum pressure. False when it does not exist in this ring. */
  setFieldSum() { return this.engine.set_field_sum(); }
  /** The same configuration over the rationals at the integer q: {P: ["p/q"...], Q: ["p/q"|null...]} or {error}. */
  fieldSumExact() { return JSON.parse(this.engine.field_sum_exact_json()); }
  /** Kron-reduce onto the first `keep` levels with the sources: {reduced, full, agree, shunt, charges} or {error}. */
  observer(keep) { return JSON.parse(this.engine.observer_json(keep)); }
  /** {m2, hbar, nu, k, levels, tail} residues for the aether; {} for other meshes. */
  aetherInfo() { return JSON.parse(this.engine.aether_info_json()); }

  free() { this.engine.free(); }
  [Symbol.dispose]() { this.free(); }
}
