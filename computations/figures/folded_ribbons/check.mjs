// Checks simulators/lib/folded-ribbons-data.js from the coordinates alone:
//  - each strip is a closed chain of distinct equilateral triangles, each a face of its regular tetrahedron
//  - the rings have the linking numbers and the Jones polynomial of the closed braid word, and the word is in its block
//  - the half twists, counted as crossings of the middle line with the sides of the strip
//  - no two triangles cut through each other
//  - the counts the page shows (checks.json): triangles, tetrahedra, holes
// Coordinates are integers; the projection is a fixed generic direction. Run: node computations/figures/folded_ribbons/check.mjs
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
const HERE = path.dirname(fileURLToPath(import.meta.url)), ROOT = path.resolve(HERE, "../../..");
const win = {}; new Function("window", fs.readFileSync(path.join(ROOT, "simulators/lib/folded-ribbons-data.js"), "utf8"))(win);
new Function("window", fs.readFileSync(path.join(ROOT, "simulators/lib/braid-ribbons.js"), "utf8"))(win);
const F = win.FoldedRibbons, QUARKS = { proton: "uud", neutron: "udd" };
const die = (m) => { console.error("folded_ribbons: " + m); process.exit(1); }, ok = (c, m) => c || die(m);
const sub = (a, b) => a.map((x, i) => x - b[i]), add = (a, b) => a.map((x, i) => x + b[i]), dot = (a, b) => a.reduce((s, x, i) => s + x * b[i], 0);
const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const mix = (a, b, t) => a.map((x, i) => x + (b[i] - x) * t), key = (p) => p.join(), d2 = (a, b) => dot(sub(a, b), sub(a, b));
const N = [0.3178, 0.5417, 0.7781], U = cross(N, [0.1931, -0.8123, 0.5503]), W = cross(N, U); // (U, W, N) is right-handed
const pr = (p) => [dot(p, U), dot(p, W) / Math.hypot(...N), dot(p, N)];
// crossings of closed polygons, seen from the side N points to
function crossings(polys) {
  const S = []; polys.forEach((P, c) => P.forEach((p, i) => S.push({ c, i, n: P.length, a: pr(p), b: pr(P[(i + 1) % P.length]) })));
  const out = [];
  S.forEach((s, x) => S.slice(x + 1).forEach((t) => {
    if (s.c === t.c && ((s.i + 1) % s.n === t.i || (t.i + 1) % t.n === s.i)) return;
    const r = sub(s.b, s.a), q = sub(t.b, t.a), w = sub(t.a, s.a), D = r[0] * q[1] - r[1] * q[0];
    if (Math.abs(D) < 1e-9) { ok(Math.hypot(...cross(r, q)) < 1e-9, "projection is not generic"); return; } // parallel in space
    const u = (w[0] * q[1] - w[1] * q[0]) / D, v = (w[0] * r[1] - w[1] * r[0]) / D;
    const far = (z) => z < -1e-7 || z > 1 + 1e-7; if (far(u) || far(v)) return;
    for (const z of [u, v]) ok(Math.abs(z) > 1e-7 && Math.abs(z - 1) > 1e-7, "projection is not generic");
    const hs = s.a[2] + u * r[2], ht = t.a[2] + v * q[2]; ok(Math.abs(hs - ht) > 1e-7, "two strands meet");
    const S1 = { c: s.c, at: s.i + u }, T1 = { c: t.c, at: t.i + v };
    out.push(hs > ht ? { over: S1, under: T1, sign: Math.sign(D) } : { over: T1, under: S1, sign: Math.sign(-D) });
  }));
  return out;
}
const linking = (X, i, j) => X.filter((x) => (x.over.c === i && x.under.c === j) || (x.over.c === j && x.under.c === i)).reduce((s, x) => s + x.sign, 0) / 2;
// Laurent polynomials in A as {exponent: coefficient}
const pa = (p, q) => { const r = { ...p }; for (const e in q) { r[e] = (r[e] || 0) + q[e]; if (!r[e]) delete r[e]; } return r; };
const pm = (p, q) => { let r = {}; for (const e in p) for (const f in q) r = pa(r, { [+e + +f]: p[e] * q[f] }); return r; };
const LOOP = { 2: -1, "-2": -1 };
// crossings as {sign, oi, oo, ui, uo} with arc names; free = loops without crossings. Value: (-A^3)^(-writhe) <D>
function jones(C, free) {
  const ends = {}; C.forEach((c, i) => ["oi", "oo", "ui", "uo"].forEach((k) => (ends[c[k]] ||= []).push(i + k)));
  const M = {}; for (const a in ends) { const [x, y] = ends[a]; M[x] = y; M[y] = x; }
  let st = new Map([[JSON.stringify(M), { 0: 1 }]]);
  C.forEach((c, i) => {
    const A = c.sign > 0 ? [["uo", "oi"], ["ui", "oo"]] : [["ui", "oi"], ["uo", "oo"]], B = c.sign > 0 ? [["oo", "uo"], ["oi", "ui"]] : [["oo", "ui"], ["oi", "uo"]], nx = new Map();
    for (const [k, p] of st) for (const [pairs, e] of [[A, 1], [B, -1]]) {
      const m = JSON.parse(k); let v = pm(p, { [e]: 1 });
      for (const [x, y] of pairs) { const a = i + x, b = i + y, s = m[a], t = m[b]; if (s === b) v = pm(v, LOOP); else { m[s] = t; m[t] = s; } delete m[a]; delete m[b]; }
      const n = JSON.stringify(Object.fromEntries(Object.entries(m).sort())); nx.set(n, pa(nx.get(n) || {}, v));
    }
    st = nx;
  });
  let v = [...st.values()].reduce(pa, {}); for (let i = 0; i < free; i++) v = pm(v, LOOP);
  const w = C.reduce((s, c) => s + c.sign, 0); return pm(v, { [-3 * w]: w % 2 ? -1 : 1 });
}
function jonesOfPolys(polys, X) {
  const ev = polys.map(() => []); X.forEach((x, i) => { ev[x.over.c].push([x.over.at, i, "o"]); ev[x.under.c].push([x.under.at, i, "u"]); });
  const C = X.map((x) => ({ sign: x.sign })); let free = 0;
  ev.forEach((E, c) => { if (!E.length) free++; E.sort((a, b) => a[0] - b[0]).forEach(([, i, k], n) => { C[i][k + "i"] = c + ":" + n; C[i][k + "o"] = c + ":" + ((n + 1) % E.length); }); });
  return jones(C, free);
}
function jonesOfWord(w, n) {
  let id = n; const at = [...Array(n).keys()], C = [];
  for (const g of w) { const i = Math.abs(g) - 1, [l, r] = [at[i], at[i + 1]], a = id++, b = id++; C.push(g > 0 ? { sign: 1, oi: l, oo: b, ui: r, uo: a } : { sign: -1, oi: r, oo: a, ui: l, uo: b }); at[i] = a; at[i + 1] = b; }
  let free = 0; at.forEach((e, i) => { if (e === i) free++; else C.forEach((c) => ["oo", "uo"].forEach((k) => { if (c[k] === e) c[k] = i; })); });
  return jones(C, free);
}
const canon = (p) => JSON.stringify(Object.entries(p).map(([e, c]) => [+e, c]).sort((a, b) => a[0] - b[0]));
// a segment meets the inside of a triangle
const pierces = (p, q, [a, b, c]) => { const n = cross(sub(b, a), sub(c, a)), s = dot(n, sub(p, a)), t = dot(n, sub(q, a)); if (s * t >= 0) return false; const x = mix(p, q, s / (s - t)); return [[a, b], [b, c], [c, a]].every(([u, v]) => dot(n, cross(sub(v, u), sub(x, u))) > 1e-9); };
const LINK = { neutrino: [], electron: [1], muon: [2], proton: [0, 0, 0], neutron: [0, 0, 0], "figure-eight": [] };
const report = {};
for (const [id, f] of Object.entries(F)) {
  const T = [], tets = new Map(), halves = [];
  f.rings.forEach((R, r) => R.tri.forEach((q, i) => {
    const [a, b, d, e] = q, P = [...new Map(q.map((p) => [key(p), p])).values()], nx = R.tri[(i + 1) % R.tri.length];
    ok(P.length === 3, `${id}: triangle ${i} has ${P.length} corners`);
    const tet = [...P, R.apex[i]]; for (let x = 0; x < 4; x++) for (let y = 0; y < x; y++) ok(d2(tet[x], tet[y]) === 8, `${id}: triangle ${i} is not a face of a regular tetrahedron`);
    ok([key(d), key(e)].sort().join("|") === [key(nx[0]), key(nx[1])].sort().join("|"), `${id}: triangle ${i} does not meet the next`);
    const o = R.other[i].map(key).sort().join("|"), all = [[0, 1], [0, 2], [1, 2]].map(([x, y]) => [key(P[x]), key(P[y])].sort().join("|"));
    ok(new Set([o, [key(a), key(b)].sort().join("|"), [key(d), key(e)].sort().join("|")]).size === 3 && all.includes(o), `${id}: wrong other exit at ${i}`);
    T.push(P); tets.set(tet.map(key).sort().join("|"), tet);
  }));
  ok(new Set(T.map((P) => P.map(key).sort().join("|"))).size === T.length, `${id}: a triangle is used twice`);
  T.forEach((P, x) => T.forEach((Q, y) => x !== y && [[0, 1], [1, 2], [2, 0]].forEach(([i, j]) => ok(!pierces(P[i], P[j], Q), `${id}: triangles ${x} and ${y} cut through each other`))));
  const core = f.rings.map((R) => R.tri.map(([a, b]) => mix(a, b, 1 / 2))), X = crossings(core), lk = [];
  core.forEach((_, i) => core.forEach((_, j) => i < j && lk.push(linking(X, i, j))));
  ok(JSON.stringify(lk) === JSON.stringify(LINK[id]), `${id}: linking numbers ${lk}`);
  const n = id === "neutrino" ? 2 : Math.max(...f.word.map(Math.abs)) + 1;
  ok(canon(jonesOfPolys(core, X)) === canon(jonesOfWord(f.word, n)), `${id}: the Jones polynomial is not that of the word`);
  // follow one side of the strip; after an odd number of half twists it closes only on the second round
  f.rings.forEach((R, r) => {
    const side = (k) => { const P = []; let s = k; do { R.tri.forEach((q, i) => { const [p, o] = s ? [q[1], q[0]] : [q[0], q[1]]; P.push(mix(p, o, 1 / 3)); const ex = s ? q[2] : q[3], nx = R.tri[(i + 1) % R.tri.length]; s = key(ex) === key(nx[0]) ? 0 : 1; }); } while (s !== k); return P; };
    const A = side(0), two = A.length > R.tri.length, l = (P) => linking(crossings([core[r], P]), 0, 1), h = two ? l(A) : l(A) + l(side(1));
    ok(h === R.half, `${id}: ring ${r} has ${h} half twists, the data say ${R.half}`); halves.push(h);
  });
  const E = new Map(); [...tets.values()].forEach((t) => [[0, 1], [0, 2], [0, 3], [1, 2], [1, 3], [2, 3]].forEach(([i, j]) => { const k = [key(t[i]), key(t[j])].sort().join("|"); E.set(k, (E.get(k) || 0) + 1); }));
  // tetrahedra joined along edges: holes = joints - pieces + connected parts
  const shared = [...E].filter(([, c]) => c > 1), TT = [...tets.values()].map((t) => t.map(key)), par = TT.map((_, i) => i), root = (i) => (par[i] === i ? i : root(par[i]));
  shared.forEach(([e]) => { const u = TT.map((t, i) => (e.split("|").every((v) => t.includes(v)) ? i : -1)).filter((i) => i >= 0); u.forEach((i) => (par[root(i)] = root(u[0]))); });
  const holes = shared.reduce((s, [, c]) => s + c, 0) - shared.length - TT.length + new Set(TT.map((_, i) => root(i))).size;
  report[id] = { triangles: T.length, tetrahedra: tets.size, holes, half: halves, linking: lk };
  const slug = f.def.slice(4), dir = path.join(ROOT, "folio/meqou-standard-model/particles-defined", slug + ".md"), md = fs.readFileSync(dir, "utf8").replace(/\s+/g, "");
  const [tex, word] = { neutrino: ["\\sigma_0\\inB_2", [1]], electron: ["\\sigma_0\\sigma_1\\sigma_0", [1, 2, 1]], muon: ["\\sigma_0^4\\sigma_1^{-1}", [1, 1, 1, 1, -2]], proton: ["(\\sigma_0\\sigma_1^{-1})^3", [1, -2, 1, -2, 1, -2]], neutron: ["\\mathcal{B}_3", [1, -2, 1, -2, 1, -2]], "figure-eight": ["\\sigma_0\\sigma_1^{-1}\\sigma_0\\sigma_1^{-1}", [1, -2, 1, -2]] }[id];
  // different words can close to the same link, so the word is compared on its own
  ok(JSON.stringify(f.word) === JSON.stringify(word), `${id}: the word is not the one in the block`);
  if (QUARKS[id]) {
    ok(f.kinds.join("") === QUARKS[id] && f.kinds.length === f.rings.length, `${id}: the rings carry ${f.kinds}`);
    ok(md.includes("\\mathcal{B}_3(" + f.kinds.map((k) => `\\mathfrak{${k}}`).join(",") + ")"), `${id}: the quarks are not those of ${slug}.md`);
    f.kinds.forEach((k) => ok(JSON.stringify(win.BraidRibbons.LANES[k].map((l) => l[2])) === "[3,2]", `${id}: a quark strand has not three and two lines`));
    ok(halves.every((h) => h % 2 === 0), `${id}: with an odd half twist the two halves of a strand would change places`);
  }
  ok(md.includes(tex), `${id}: ${tex} is not in ${slug}.md`);
}
fs.writeFileSync(path.join(HERE, "checks.json"), JSON.stringify(report, null, 1) + "\n");
console.log("folded_ribbons: " + Object.entries(report).map(([k, r]) => `${k} ${r.triangles} triangles, ${r.tetrahedra} tetrahedra, ${r.holes} holes, half twists ${r.half}`).join("; "));
