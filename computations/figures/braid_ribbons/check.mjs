/* Checks the drawings of simulators/braid_ribbons.html against the paper. Words, signs, closures and
 * braid identities are exact (integers; Artin action on the free group, which is faithful). The
 * number of light lines along every ribbon is compared with the degree of its strand.
 * Usage: node computations/figures/braid_ribbons/check.mjs   (writes checks.json beside this file) */
import { readFileSync, writeFileSync } from "node:fs";
import { execFileSync } from "node:child_process";
import assert from "node:assert/strict";
const ROOT = new URL("../../../", import.meta.url).pathname;
await import(ROOT + "simulators/lib/braid-ribbons.js");
await import(ROOT + "simulators/lib/braid-ribbons-cards.js");
const { Tangle, drawTangle, lines, LANES } = globalThis.BraidRibbons, CARDS = globalThis.BraidRibbonCards;

// ---------- the block text each word must appear in ----------
const TEXT = {
  "crossing": ["\\sigma_1\\sigma_2\\sigma_1"], "braid-relation": ["\\sigma_1\\sigma_2\\sigma_1=\\sigma_2\\sigma_1\\sigma_2"],
  "hexagon": ["braiding", "satisfying the hexagon axioms"], "full-twist": ["\\Delta_n^2 = (\\sigma_1 \\cdots \\sigma_{n-1})^n", "word reversal fixes"],
  "hecke-relation": ["(T - q)(T + q^{-1}) = 0"], "time-of-a-pair": ["T_{X \\otimes Y} \\;=\\; M_{X,Y} \\circ (T_X \\otimes T_Y)", "M_{X,Y} \\;=\\; \\beta_{Y,X} \\circ \\beta_{X,Y}"],
  "snake": ["\\mathrm{ev} \\colon V \\otimes V^{\\vee} \\to \\emptystrand", "\\mathrm{coev} \\colon \\emptystrand \\to V^{\\vee} \\otimes V"],
  "cap-and-cup": ["e = \\mathrm{coev} \\circ \\mathrm{ev}", "e_1 e_2 e_1 = e_1"], "pairing": ["A \\otimes A \\ar[r, \"\\mu\"]"],
  "time-by-parts": ["\\int d_T a = 0", "\\int (Ta)\\, b = \\int a\\, (Tb)"], "discrete-stokes": ["transposes $d_k^{\\mathsf T}$"],
  "dirac-braiding": ["x_+ = \\beta_{X,Y}", "x_- = \\beta_{Y,X}"], "dirac-connection": ["\\mathcal{D}_\\nabla = q^{-1} N + (1 - q^{-1})\\, P", "P = x_- \\circ x_+ = \\mu \\circ (1_A \\otimes \\iota) \\circ \\nabla"],
  "dirac-twisted": ["P(\\nabla_E^{a}) = P(\\nabla_E) + r \\circ \\bigl(1_E \\otimes \\iota(a)\\bigr)"], "strands": ["degree](#meqou-foundations:def:strand-degree) $2$", "Hecke strand of degree $3$", "$L$ is a [line]"],
  "photon": ["\\mathbf{1} + \\varphi_0\\,\\sigma_0 + \\varphi_1\\,\\sigma_1 + \\varphi_{01}\\,\\sigma_0\\sigma_1^{-1}"], "electron": ["e^- = \\sigma_0\\sigma_1\\sigma_0", "linking number $+1$"],
  "positron": ["\\sigma_0^{-1}\\sigma_1^{-1}\\sigma_0^{-1}", "linking number $-1$"], "muon": ["\\sigma_0^4\\sigma_1^{-1}", "linking number $2$"], "tau": ["\\sigma_0^6\\sigma_1^{-1}", "linking number $3$"],
  "neutrino": ["one full twist", "framing $+1$", "closure of $\\sigma_0 \\in B_2$"], "pion": ["$\\pi^+$ is $\\sigma_0^2$", "linking number $+1$"],
  "proton": ["\\mathcal{B}_3(\\mathfrak{u},\\mathfrak{u},\\mathfrak{d})", "(\\sigma_0\\sigma_1^{-1})^3"], "neutron": ["\\mathcal{B}_3(\\mathfrak{u},\\mathfrak{d},\\mathfrak{d})"],
  "beta-vertex": ["(\\sigma_0\\sigma_1)^5 = e^- \\cdot"], "w-boson": ["\\sigma_0^4 \\in B_2"], "z-boson": ["Z = \\sigma_0^6 \\in B_2", "linking number $3$"], "higgs": ["H = \\sigma_0^8 \\in B_2", "linking number $4$"],
};
const files = execFileSync("git", ["-C", ROOT, "grep", "-hnE", "--name-only", "label: [\"'](def|prop|rem|lem):", "--", "folio/*.ts"], { encoding: "utf8" }).trim().split("\n");
const byLabel = new Map();
for (const f of files) { const m = readFileSync(ROOT + f, "utf8").match(/label: ["']([^"']+)["']/); if (m) byLabel.set(f.split("/")[1] + ":" + m[1], f); }

// ---------- exact braid arithmetic ----------
const reduce = (w) => { const o = []; for (const x of w) o.at(-1) === -x ? o.pop() : o.push(x); return o; };
const artin = (w, n) => { let img = Array.from({ length: n }, (_, j) => [j + 1]); for (const g of w) { const a = Math.abs(g), b = a + 1, s = Array.from({ length: n }, (_, j) => [j + 1]); if (g > 0) { s[a - 1] = [a, b, -a]; s[b - 1] = [a]; } else { s[a - 1] = [b]; s[b - 1] = [-b, a, b]; } img = img.map((v) => reduce(v.flatMap((x) => (x > 0 ? s[x - 1] : s[-x - 1].map((y) => -y).reverse())))); } return JSON.stringify(img); };
const same = (a, b, n) => artin(a, n) === artin(b, n);
/** components and total linking number of the closure; sign = sign of the letter */
function closure(w, n) {
  let p = Array.from({ length: n }, (_, i) => i); const meet = [];
  for (const g of w) { const i = Math.abs(g) - 1; meet.push([p[i], p[i + 1], Math.sign(g)]); [p[i], p[i + 1]] = [p[i + 1], p[i]]; }
  const c = Array(n).fill(-1); let k = 0; for (let s = 0; s < n; s++) if (c[s] < 0) { for (let t = s; c[t] < 0; t = p.indexOf(t)) c[t] = k; k++; }
  const pair = {}; for (const [a, b, e] of meet) if (c[a] !== c[b]) { const key = [c[a], c[b]].sort().join(); pair[key] = (pair[key] || 0) + e; }
  return { components: k, linking: Object.fromEntries(Object.entries(pair).map(([a, v]) => [a, v / 2])), writhe: w.reduce((s, g) => s + Math.sign(g), 0) };
}

// ---------- 1. ribbons: lines = degree, and the strand in front is the one the sign names ----------
// degrees: V 2, W 3, L 1 (def:standard-model S0); a quark strand has a W half and an isospin half, 3 + 2
const DEG = { V: 2, v: 2, p: 2, P: 2, W: 3, L: 1, l: 1, V1: 1, W1: 1, u: 5, d: 5, "d̄": 5, A: 0, O: 0, X: 0, Y: 0, Z: 0, E: 0 };
const NAME = { V: 2, "V^{*}": 2, W: 3, L: 1, "L^{*}": 1, u: 5, d: 5, "d̄": 5 };
assert.deepEqual(LANES.u.map(([c, , n]) => [c, n]), [["W", 3], ["U", 2]]); assert.deepEqual(LANES.d.map(([c, , n]) => [c, n]), [["W", 3], ["D", 2]]);
let ribbons = 0;
function checkRibbons(t, id) {
  const svg = drawTangle(t, 46).svg, kinds = [...t.paths.filter((p) => p.v.length > 1).map((p) => p.c), ...t.tets.map((x) => x.over.c), ...t.turns.map((x) => x.c)];
  for (const k of kinds) { assert.ok(k in DEG, `${id}: kind ${k}`); assert.equal(lines(k).length, DEG[k], `${id}: lines of ${k}`); }
  assert.equal((svg.match(/stroke="#ffffff" stroke-width="1" /g) || []).length, kinds.reduce((a, k) => a + DEG[k], 0), `${id}: lines drawn`);
  for (const l of t.labels) if (l.text in NAME && l.y < 0) { const p = t.paths.find((q) => q.v[0][0] === l.x && q.v[0][1] === 0); assert.ok(p && DEG[p.c] === NAME[l.text], `${id}: label ${l.text}`); }
  for (const x of t.tets) { // slope of the front strand where the two cross
    const q = x.q || [x.i + .5, x.y], v = x.over.fine; let b = [1e9]; for (let k = 1; k < v.length; k++) { const d = Math.hypot((v[k][0] + v[k - 1][0]) / 2 - q[0], (v[k][1] + v[k - 1][1]) / 2 - q[1]); if (d < b[0]) b = [d, v[k][0] - v[k - 1][0], v[k][1] - v[k - 1][1]]; }
    assert.ok(b[2] > 0 && Math.sign(b[1]) === x.e, `${id}: wrong strand in front`);
  }
  ribbons += kinds.length;
}
// one full turn of a ribbon winds like sigma^2: its left edge comes forward as it moves right
{ const t = new Tangle(["V"]).turn(0).turns[0], p = t.at(Math.round(t.N * .4), -1); assert.ok(p[2] > 0 && Math.abs(p[0]) < .28); }

// ---------- 2. what is drawn is what the block says ----------
const report = {};
for (const [id, c] of Object.entries(CARDS)) {
  const f = byLabel.get(c.def); assert.ok(f, `${id}: no block ${c.def}`);
  const md = readFileSync(ROOT + f.replace(/\.ts$/, ".md"), "utf8"); for (const t of TEXT[id] || [null]) assert.ok(t && md.includes(t), `${id}: ${c.def} does not contain ${t}`);
  for (const e of c.eq()) if (e instanceof Tangle) checkRibbons(e, id);
  const drawn = c.eq().filter((e) => e instanceof Tangle && e.tets.length).map((t) => t.tets.map((x) => (x.i + 1) * x.e));
  for (const w of drawn) assert.ok(c.words.some((v) => String(v) === String(w)), `${id}: draws ${w}`);
  for (const w of c.words) if (w.length && !(id === "beta-vertex" && w.length === 3)) assert.ok(drawn.some((v) => String(v) === String(w)), `${id}: does not draw ${w}`);
  const r = { block: c.def, source: f, words: c.words };
  if (c.link) { const n = Math.max(...c.words[0].map(Math.abs)) + 1, k = closure(c.words[0], n); r.closure = k; assert.equal(k.components, c.link[0], id); for (const v of Object.values(k.linking)) assert.equal(v, c.link[1], id); if (id === "neutrino") assert.equal(k.writhe, 1); }
  report[id] = r;
}

// ---------- 3. the identities drawn ----------
assert.ok(same([1, -1], [], 2)); assert.ok(same([1, 2, 1], [2, 1, 2], 3)); assert.ok(!same([1, 2, 1], [2, 1, 1], 3)); assert.ok(same([1, 2, 1, 2, 1, 2], [2, 1, 2, 1, 2, 1], 3));
assert.ok(same([1, 2, 1, 2, 1, 2, 1, 2, 1, 2], [1, 2, 1, 1, 2, 1, 1, 2, 1, 2], 3)); // (s0 s1)^5 = e . e . (s0 s1)^2
for (let h = -5; h <= 5; h++) { const T = [[h, 1], [1, 0]], I = [[0, 1], [1, -h]]; for (const i of [0, 1]) for (const j of [0, 1]) { assert.equal(T[i][0] * I[0][j] + T[i][1] * I[1][j], +(i === j)); assert.equal(T[i][j] - I[i][j], i === j ? h : 0); } } // T - T^{-1} = h when T^2 = hT + 1
writeFileSync(new URL("checks.json", import.meta.url), JSON.stringify({ convention: "word left to right = bottom to top; in sigma_i the strand from lower left to upper right is in front (as figures/braid-closures)", lines: "light lines along a ribbon = degree of its strand: V 2, W 3, L 1, quark 3 + 2", figures: report }, null, 2) + "\n");
console.log(`braid_ribbons: ${Object.keys(report).length} drawings agree with their blocks; ${ribbons} ribbons carry as many lines as their degree; identities hold`);
