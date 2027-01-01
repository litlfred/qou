/* Checks the drawings of simulators/tetra_ribbons.html against the paper. Words, signs, closures and
 * braid identities are exact (integers; Artin action on the free group, which is faithful); the
 * geometry of the tetrahedron is floating point with tolerance 1e-12.
 * Usage: node computations/figures/tetra_ribbons/check.mjs   (writes checks.json beside this file) */
import { readFileSync, writeFileSync } from "node:fs";
import { execFileSync } from "node:child_process";
import assert from "node:assert/strict";
const ROOT = new URL("../../../", import.meta.url).pathname;
await import(ROOT + "simulators/lib/tetra-ribbons.js");
await import(ROOT + "simulators/lib/tetra-ribbons-cards.js");
const { tetra, strips, touching, Tangle } = globalThis.TetraRibbons, CARDS = globalThis.TetraRibbonCards;

// ---------- the block text each word must appear in ----------
const TEXT = {
  "crossing": ["\\sigma_1\\sigma_2\\sigma_1"], "braid-relation": ["\\sigma_1\\sigma_2\\sigma_1=\\sigma_2\\sigma_1\\sigma_2"],
  "hecke-relation": ["(T - q)(T + q^{-1}) = 0"], "time-of-a-pair": ["T_{X \\otimes Y} \\;=\\; M_{X,Y} \\circ (T_X \\otimes T_Y)", "M_{X,Y} \\;=\\; \\beta_{Y,X} \\circ \\beta_{X,Y}"],
  "snake": ["\\mathrm{ev} \\colon V \\otimes V^{\\vee} \\to \\emptystrand", "\\mathrm{coev} \\colon \\emptystrand \\to V^{\\vee} \\otimes V"],
  "cap-and-cup": ["e = \\mathrm{coev} \\circ \\mathrm{ev}", "e_1 e_2 e_1 = e_1"], "pairing": ["A \\otimes A \\ar[r, \"\\mu\"]"],
  "time-by-parts": ["\\int d_T a = 0", "\\int (Ta)\\, b = \\int a\\, (Tb)"], "discrete-stokes": ["transposes $d_k^{\\mathsf T}$"], "stokes-crossings": ["nonabelian Stokes theorem"],
  "dirac-braiding": ["x_+ = \\beta_{X,Y}", "x_- = \\beta_{Y,X}"], "dirac-connection": ["\\mathcal{D}_\\nabla = q^{-1} N + (1 - q^{-1})\\, P", "P = x_- \\circ x_+ = \\mu \\circ (1_A \\otimes \\iota) \\circ \\nabla"],
  "dirac-twisted": ["P(\\nabla_E^{a}) = P(\\nabla_E) + r \\circ \\bigl(1_E \\otimes \\iota(a)\\bigr)"], "strands": ["degree](#meqou-foundations:def:strand-degree) $2$", "Hecke strand of degree $3$", "$L$ is a [line]"],
  "photon": ["\\mathbf{1} + \\varphi_0\\,\\sigma_0 + \\varphi_1\\,\\sigma_1 + \\varphi_{01}\\,\\sigma_0\\sigma_1^{-1}"], "electron": ["e^- = \\sigma_0\\sigma_1\\sigma_0", "linking number $+1$"],
  "positron": ["\\sigma_0^{-1}\\sigma_1^{-1}\\sigma_0^{-1}", "linking number $-1$"], "muon": ["\\sigma_0^4\\sigma_1^{-1}", "linking number $2$"], "tau": ["\\sigma_0^6\\sigma_1^{-1}", "linking number $3$"],
  "neutrino": ["one full twist", "framing $+1$", "closure of $\\sigma_0 \\in B_2$"], "pion": ["$\\pi^+$ is $\\sigma_0^2$", "linking number $+1$"],
  "proton": ["\\mathcal{B}_3(\\mathfrak{u},\\mathfrak{u},\\mathfrak{d})", "(\\sigma_0\\sigma_1^{-1})^3"], "neutron": ["\\mathcal{B}_3(\\mathfrak{u},\\mathfrak{d},\\mathfrak{d})"],
  "beta-vertex": ["(\\sigma_0\\sigma_1)^5 = e^- \\cdot"], "w-boson": ["\\sigma_0^4 \\in B_2"], "z-boson": ["Z = \\sigma_0^6 \\in B_2", "linking number $3$"], "higgs": ["H = \\sigma_0^8 \\in B_2", "linking number $4$"],
};
const files = execFileSync("git", ["-C", ROOT, "grep", "-hnE", "--name-only", "label: [\"'](def|prop|rem):", "--", "folio/*.ts"], { encoding: "utf8" }).trim().split("\n");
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

// ---------- 1. one crossing = one tetrahedron, ribbons = middle thirds of its faces ----------
const sub = (a, b) => a.map((v, i) => v - b[i]), dot = (a, b) => a.reduce((s, v, i) => s + v * b[i], 0), cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]], len = (a) => Math.sqrt(dot(a, a)), near = (a, b) => assert.ok(Math.abs(a - b) < 1e-12, `${a} ${b}`);
const orient = (q) => Math.sign(dot(sub(q.r, q.l), cross(sub(q.b, q.l), sub(q.t, q.l))));
for (const e of [1, -1]) {
  const q = tetra(0, 1, e), K = ["l", "r", "b", "t"];
  for (const a of K) for (const b of K) if (a < b) near(len(sub(q[a], q[b])), 2);             // regular
  const s = strips(q), ends = { rise: [["l", "b"], ["l", "r"], ["t", "r"]], fall: [["b", "r"], ["b", "t"], ["l", "t"]] };
  for (const k of ["rise", "fall"]) ends[k].forEach(([a, b], j) => { near(len(sub(s[k][j][0], q[a])), 2 / 3); near(len(sub(s[k][j][1], q[a])), 4 / 3); near(len(sub(s[k][j][1], q[b])), 2 / 3); });
  // the rising strand folds over the front edge exactly for sigma_i
  assert.equal(Math.sign(s.rise[1][0][2] - s.fall[1][0][2]), e);
}
// the orientation of the tetrahedron is the sign of the letter (up to one fixed choice): ruleQ_letter
assert.equal(orient(tetra(0, 1, 1)), -orient(tetra(0, 1, -1)));
// neighbours in different slots share an edge in space exactly when the signs differ
for (const a of [1, -1]) for (const b of [1, -1]) for (const up of [1, -1]) assert.equal(touching(a, b, up), a !== b);
// one full turn of a ribbon winds like sigma^2: its left edge comes forward as it moves right
{ const t = new Tangle(["V"]).turn(0), E = t.items.filter((i) => i.edge), L = E.slice(0, E.length / 2), m = L[Math.round(L.length * .25)].pts[0]; assert.ok(m[2] > 0 && Math.abs(m[0]) < .17); }

// ---------- 2. what is drawn is what the block says ----------
const report = {};
for (const [id, c] of Object.entries(CARDS)) {
  const f = byLabel.get(c.def); assert.ok(f, `${id}: no block ${c.def}`);
  const md = readFileSync(ROOT + f.replace(/\.ts$/, ".md"), "utf8"); for (const t of TEXT[id] || [null]) assert.ok(t && md.includes(t), `${id}: ${c.def} does not contain ${t}`);
  const drawn = c.eq().filter((e) => e instanceof Tangle && e.tets.length).map((t) => t.tets.map((x) => (x.i + 1) * x.e));
  for (const w of drawn) assert.ok(c.words.some((v) => String(v) === String(w)), `${id}: draws ${w}`);
  for (const w of c.words) if (w.length && !(id === "beta-vertex" && w.length === 3)) assert.ok(drawn.some((v) => String(v) === String(w)), `${id}: does not draw ${w}`);
  const r = { block: c.def, source: f, words: c.words };
  if (c.link) { const n = Math.max(...c.words[0].map(Math.abs)) + 1, k = closure(c.words[0], n); r.closure = k; assert.equal(k.components, c.link[0], id); for (const v of Object.values(k.linking)) assert.equal(v, c.link[1], id); if (id === "neutrino") assert.equal(k.writhe, 1); }
  report[id] = r;
}

// ---------- 3. the identities drawn ----------
assert.ok(same([1, -1], [], 2)); assert.ok(same([1, 2, 1], [2, 1, 2], 3)); assert.ok(!same([1, 2, 1], [2, 1, 1], 3));
const far = [1, 2, 2, -1], nr = [1, 1]; assert.ok(same([1, 2, 2, 1], [...far, ...nr], 3)); assert.ok(!same([1, 2, 2, 1], [...nr, ...far], 3));
assert.ok(same([1, 2, 1, 2, 1, 2, 1, 2, 1, 2], [1, 2, 1, 1, 2, 1, 1, 2, 1, 2], 3)); // (s0 s1)^5 = e . e . (s0 s1)^2
for (let h = -5; h <= 5; h++) { const T = [[h, 1], [1, 0]], I = [[0, 1], [1, -h]]; for (const i of [0, 1]) for (const j of [0, 1]) { assert.equal(T[i][0] * I[0][j] + T[i][1] * I[1][j], +(i === j)); assert.equal(T[i][j] - I[i][j], i === j ? h : 0); } } // T - T^{-1} = h when T^2 = hT + 1
writeFileSync(new URL("checks.json", import.meta.url), JSON.stringify({ convention: "word left to right = bottom to top; in sigma_i the strand from lower left to upper right is in front (as figures/braid-closures)", fold_rule: "slot and orientation of a tetrahedron give the letter (QOU.BraidsAndKnots.QTetFoldRibbon.ruleQ_letter); neighbours share an edge in space exactly when signs differ", figures: report }, null, 2) + "\n");
console.log(`tetra_ribbons: ${Object.keys(report).length} drawings agree with their blocks; geometry and identities hold`);
