// node --test tests/bring-braids-3d.test.mjs
//
// What simulators/bring_braids_3d.html claims, checked without a screen: the
// tiling closes up to a surface of genus 4, the loops close, every letter of a
// word is drawn as exactly one crossing, and the smooth solid does not cut
// through itself.
import { test } from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { PARTICLES } from "../simulators/lib/particles-data.mjs";

const read = (p) => JSON.parse(readFileSync(new URL(p, import.meta.url), "utf8"));
await import("../simulators/bring_braids_3d/geometry.js");
await import("../simulators/bring_braids_3d/drawing.js");
const B = globalThis.Bring;
const D = globalThis.BringDrawing;

const nucleon = PARTICLES.find((p) => p.id === "proton").word.letters;
const words = [
  ...PARTICLES.filter((p) => p.word).map((p) => p.word),
  ...[
    [2, 3],
    [2, 5],
    [2, 7],
    [2, 9],
    [3, 4],
    [3, 5],
  ].map(([m, n]) => D.torus(m, n)),
  ...["cube", "one", "free"].flatMap((bond) =>
    [
      [1, 1],
      [2, 2],
      [6, 6],
    ].map(([z, n]) => D.nucleus(nucleon, z, n, bond)),
  ),
];

test("24 pentagons, 12 of each kind, four at each of 30 corners: genus 4", () => {
  assert.equal(B.pentagons.length, 24);
  assert.equal(B.pentagons.filter((p) => p.ram).length, 12);
  const at = new Map();
  B.cornerId.flat().forEach((c) => at.set(c, (at.get(c) ?? 0) + 1));
  assert.equal(at.size, 30);
  assert.ok([...at.values()].every((n) => n === 4));
  assert.equal(30 - (24 * 5) / 2 + 24, 2 - 2 * 4);
});

test("each loop closes up on the surface", () => {
  for (const L of read("../simulators/bring_braids_3d/loops.json").loops) {
    const at = (t, s) => B.ap(L.frame, [Math.sinh(t) * Math.cosh(s), Math.sinh(s), Math.cosh(t) * Math.cosh(s)]);
    const a = B.fold(at(-L.length / 2, 0.3));
    const b = B.fold(at(L.length / 2, 0.3));
    assert.equal(a.p, b.p, L.id);
    assert.ok(Math.hypot(a.q[0] - b.q[0], a.q[1] - b.q[1]) < 1e-5, L.id);
  }
});

test("the nuclides are those of computations/nuclide-list.json", () => {
  const src = read("../computations/nuclide-list.json").map((x) => [x.p, x.n, x.full_name]);
  assert.deepEqual(read("../simulators/bring_braids_3d/nuclides.json").nuclides, src);
});

test("six-crossing bonds at A = 14 give the word of RuledAtomWord14C.lean: 162 crossings, writhe 0, pure", () => {
  const w = D.nucleus(nucleon, 6, 8, "cube");
  assert.equal(w.strands, 42);
  assert.equal(w.letters.length, 162);
  assert.equal(
    w.letters.reduce((s, l) => s + Math.sign(l), 0),
    0,
  );
  assert.equal(D.components(w).n, 42);
});

test("every letter is drawn as one crossing with one gap", () => {
  for (const share of [1, 0.5]) {
    for (const w of words) {
      const st = D.strands(w);
      const whole = st.make(() => false, share, 40);
      const broken = st.make((gap) => gap < 0.4, share, 40);
      assert.equal(whole.length, w.strands);
      assert.equal(broken.length - w.strands, w.letters.length, "gaps");
      const height = whole.map((r) => {
        let i = 0;
        return (u) => {
          while (i < r.pts.length - 2 && r.pts[i + 1][0] < u) i++;
          const [a, b] = [r.pts[i], r.pts[i + 1]];
          return a[1] + ((b[1] - a[1]) * (u - a[0])) / (b[0] - a[0]);
        };
      });
      let crossings = 0;
      const steps = st.n * 37;
      let before = height.map((h) => h(0));
      for (let k = 1; k <= steps; k++) {
        const now = height.map((h) => h(k / steps));
        for (let a = 0; a < now.length; a++)
          for (let b = 0; b < a; b++) if ((before[a] - before[b]) * (now[a] - now[b]) < 0) crossings++;
        before = now;
      }
      assert.equal(crossings, w.letters.length, "crossings");
    }
  }
});

test("the wedge map and its inverse agree, and fix the side of a wedge", () => {
  for (let u = 0; u <= 1; u += 0.05)
    for (let v = 0; u + v <= 1 + 1e-9; v += 0.05) {
      const [a, b] = D.toGrid(...D.fromGrid(u, v));
      assert.ok(Math.hypot(a - u, b - v) < 1e-6);
      if (u + v > 1 - 1e-9) assert.ok(Math.abs(a + b - 1) < 1e-6);
    }
});

test("the smooth solid, as drawn, is closed of genus 4 and does not cut through itself", () => {
  const s = D.subdivide(D.subdivide(read("../simulators/bring_braids_3d/shape.json")));
  const side = ((s.n + 1) * (s.n + 2)) / 2;
  const row = [];
  for (let i = 0, c = 0; i <= s.n; c += s.n + 1 - i++) row.push(c);
  const F = [];
  for (let w = 0; w < 120; w++) {
    const g = (i, j) => s.grid[w * side + row[i] + j];
    for (let i = 0; i < s.n; i++)
      for (let j = 0; i + j < s.n; j++) {
        F.push([g(i, j), g(i + 1, j), g(i, j + 1)]);
        if (i + j < s.n - 1) F.push([g(i + 1, j), g(i + 1, j + 1), g(i, j + 1)]);
      }
  }
  // closed and oriented: each directed edge once, with its reverse
  const nv = s.pos.length / 3;
  const directed = new Set(F.flatMap(([a, b, c]) => [a * nv + b, b * nv + c, c * nv + a]));
  assert.equal(directed.size, 3 * F.length);
  const edges = [];
  for (const k of directed) {
    const [a, b] = [Math.floor(k / nv), k % nv];
    assert.ok(directed.has(b * nv + a));
    if (a < b) edges.push([a, b]);
  }
  assert.equal(nv - edges.length + F.length, -6);
  // seen from outside the pentagons turn the same way as in the plane, so no diagram is mirrored
  const at3 = (i, k) => s.pos[3 * i + k];
  const volume = F.reduce(
    (v, [a, b, c]) =>
      v +
      at3(a, 0) * (at3(b, 1) * at3(c, 2) - at3(b, 2) * at3(c, 1)) -
      at3(a, 1) * (at3(b, 0) * at3(c, 2) - at3(b, 2) * at3(c, 0)) +
      at3(a, 2) * (at3(b, 0) * at3(c, 1) - at3(b, 1) * at3(c, 0)),
    0,
  );
  assert.ok(volume > 0);
  // no edge passes through a triangle it does not touch
  const X = Array.from({ length: nv }, (_, i) => s.pos.slice(3 * i, 3 * i + 3));
  const sub = (a, b) => [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
  const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
  const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
  const h = s.scale / 16;
  const cells = (ps, f) => {
    const lo = [0, 1, 2].map((k) => Math.floor(Math.min(...ps.map((p) => p[k])) / h));
    const hi = [0, 1, 2].map((k) => Math.floor(Math.max(...ps.map((p) => p[k])) / h));
    for (let x = lo[0]; x <= hi[0]; x++)
      for (let y = lo[1]; y <= hi[1]; y++) for (let z = lo[2]; z <= hi[2]; z++) f(`${x},${y},${z}`);
  };
  const grid = new Map();
  F.forEach((t, i) =>
    cells(
      t.map((v) => X[v]),
      (c) => (grid.has(c) ? grid.get(c).push(i) : grid.set(c, [i])),
    ),
  );
  let hits = 0;
  for (const [u, v] of edges) {
    const d = sub(X[v], X[u]);
    const near = new Set();
    cells([X[u], X[v]], (c) => (grid.get(c) ?? []).forEach((i) => near.add(i)));
    for (const i of near) {
      const t = F[i];
      if (t.includes(u) || t.includes(v)) continue;
      const e1 = sub(X[t[1]], X[t[0]]);
      const e2 = sub(X[t[2]], X[t[0]]);
      const p = cross(d, e2);
      const det = dot(e1, p);
      if (Math.abs(det) < 1e-9) continue;
      const o = sub(X[u], X[t[0]]);
      const a = dot(o, p) / det;
      const q = cross(o, e1);
      const b = dot(d, q) / det;
      const at = dot(e2, q) / det;
      if (a >= 0 && b >= 0 && a + b <= 1 && at >= 0 && at <= 1) hits++;
    }
  }
  assert.equal(hits, 0);
});

// Linking numbers between the components of a closed braid: each letter between strands of two different
// components adds half its sign.
function linking(w) {
  const { n, c } = D.components(w),
    pos = [...Array(w.strands).keys()], // pos[i] = strand at place i
    L = [...Array(n)].map(() => Array(n).fill(0));
  for (const l of w.letters) {
    const i = Math.abs(l) - 1,
      a = c[pos[i]],
      b = c[pos[i + 1]];
    if (a !== b) {
      L[a][b] += Math.sign(l) / 2;
      L[b][a] += Math.sign(l) / 2;
    }
    [pos[i], pos[i + 1]] = [pos[i + 1], pos[i]];
  }
  return L.flat()
    .filter((_, k) => k % (n + 1))
    .sort((x, y) => x - y);
}

test("the simplest form of a word closes up to a link with the same components and linking numbers", () => {
  for (const w of words.filter((w) => w.strands <= 12)) {
    const s = D.simplest(w);
    assert.ok(s.strands <= w.strands);
    assert.equal(D.components(s).n, D.components(w).n, JSON.stringify(w.letters));
    assert.deepEqual(linking(s), linking(w), JSON.stringify(w.letters));
  }
  const e = D.simplest(PARTICLES.find((p) => p.id === "electron").word);
  assert.deepEqual([e.strands, e.letters], [2, [1, 1]]); // the Hopf link
  // down to one strand, the neutrino's lone crossing goes with its strand: one cap and one cup, the unknot
  const nu = D.simplest(PARTICLES.find((p) => p.id === "neutrino").word, 1);
  assert.deepEqual([nu.strands, nu.letters, nu.moves.length], [1, [], 1]);
  for (const w of words.filter((w) => w.strands <= 12)) assert.equal(D.components(D.simplest(w, 1)).n, D.components(w).n);
});

test("the six loops of the FCC covering close up through one corner along sides of the tiling", () => {
  const f = read("../simulators/bring_braids_3d/fcc_loops.json");
  assert.equal(f.loops.length, 6);
  for (const L of f.loops) {
    let here = f.baseCorner;
    for (const [p, k, dir] of L.sides) {
      const from = B.cornerId[p][dir > 0 ? k : (k + 1) % 5],
        to = B.cornerId[p][dir > 0 ? (k + 1) % 5 : k];
      assert.equal(from, here, `loop ${L.id}`);
      here = to;
    }
    assert.equal(here, f.baseCorner, `loop ${L.id} closes`);
  }
});

test("the sphere pictures: an icosahedron and Kepler's small stellated dodecahedron, genus 4 as a surface", async () => {
  globalThis.window = globalThis;
  await import("../simulators/bring_braids_3d/sphere.js");
  const S = globalThis.BringSphere;
  assert.equal(S.edges.length, 30);
  assert.equal(S.faces.length, 20);
  assert.equal(S.star.length, 30);
  // 12 pentagram faces, one on the five neighbours of each corner: V − E + F = 12 − 30 + 12 = −6, genus 4
  assert.equal(2 - (12 - S.star.length + 12), 8);
});

test("dessin walk: the table reproduces every dart, and particle walks close on the surface", async () => {
  const { readFileSync } = await import("node:fs");
  await import("../simulators/bring_braids_3d/geometry.js");
  await import("../simulators/bring_braids_3d/dessin.js");
  const D = globalThis.BringDessin,
    F = globalThis.Bring.cornerId,
    t = JSON.parse(readFileSync(new URL("../simulators/bring_braids_3d/dart_walk.json", import.meta.url))).table;
  const P = [];
  (function r(a, s) {
    if (!s.length) P.push(a);
    s.forEach((x, i) => r([...a, x], s.filter((_, j) => j !== i)));
  })([], [0, 1, 2, 3, 4]);
  for (const g of P) assert.ok(D.eq(D.evalWalk(t[D.lehmer(g)]), g));
  for (const L of [[], [1], [1, 2, 1], [1, 1], [-1, 2, -1, 2, -1, 2]]) {
    const legs = D.legs({ strands: 3, letters: L }, t);
    assert.equal(legs[3], "");
    assert.ok(D.eq(D.evalWalk(legs.join("")), D.id));
    const W = D.walkOn(F, legs.join(""));
    assert.deepEqual(W.end, [F[0][0], F[0][1]]);
  }
  assert.equal(D.legs({ strands: 4, letters: [1] }, t), null);
});
