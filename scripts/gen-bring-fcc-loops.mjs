// node scripts/gen-bring-fcc-loops.mjs [--check]
//
// Writes simulators/bring_braids_3d/fcc_loops.json: the six loops of the FCC covering of Bring's surface
// (computations/probes/fcc_covering_bring/six_loops.json) in the simulator's own numbering of pentagons and
// sides. The two numberings of the {5,4} tiling are matched by a map of tilings (corners to corners, pentagons
// to pentagons, in cyclic order). Any such map is as good as any other: the probe says the loop system is not
// unique, and the map only moves it by a symmetry of Bring's surface.
import { readFileSync, writeFileSync } from "node:fs";

const root = new URL("../", import.meta.url);
await import(new URL("simulators/bring_braids_3d/geometry.js", root));
const B = globalThis.Bring;
const src = JSON.parse(readFileSync(new URL("computations/probes/fcc_covering_bring/six_loops.json", root), "utf8"));
const out = new URL("simulators/bring_braids_3d/fcc_loops.json", root);

const simFaces = B.cornerId.map((c) => c.slice());
const jFaces = src.pentagons;
const edgesOf = (faces) => {
  const m = new Map();
  faces.forEach((f, p) =>
    f.forEach((a, k) => {
      const b = f[(k + 1) % 5],
        key = a < b ? a + "," + b : b + "," + a;
      if (!m.has(key)) m.set(key, []);
      m.get(key).push([p, k]);
    }),
  );
  return m;
};
const simE = edgesOf(simFaces),
  jE = edgesOf(jFaces);
if (simE.size !== 60 || jE.size !== 60) throw Error("expected 60 edges");

// try to extend a map that sends json face 0 to sim face 0 with a given turn and direction
function tryMap(turn, dir) {
  const cm = new Map(),
    fm = new Map(),
    used = new Set();
  const setFace = (jf, sf, start, d) => {
    if (fm.has(jf)) return fm.get(jf) === sf;
    if (used.has(sf)) return false;
    fm.set(jf, sf);
    used.add(sf);
    for (let k = 0; k < 5; k++) {
      const a = jFaces[jf][k],
        b = simFaces[sf][(((start + d * k) % 5) + 5) % 5];
      if (cm.has(a) && cm.get(a) !== b) return false;
      cm.set(a, b);
    }
    return true;
  };
  if (!setFace(0, 0, turn, dir)) return null;
  const queue = [0];
  while (queue.length) {
    const jf = queue.shift(),
      sf = fm.get(jf),
      f = jFaces[jf];
    for (let k = 0; k < 5; k++) {
      const a = f[k],
        b = f[(k + 1) % 5],
        key = a < b ? a + "," + b : b + "," + a;
      const other = jE.get(key).find(([p]) => p !== jf);
      if (!other || fm.has(other[0])) continue;
      const ma = cm.get(a),
        mb = cm.get(b),
        sk = ma < mb ? ma + "," + mb : mb + "," + ma,
        so = (simE.get(sk) || []).find(([p]) => p !== sf);
      if (!so) return null;
      // in the other json face, a then b sit at positions i, i+e; place them on the sim face the same way
      const g = jFaces[other[0]],
        i = g.indexOf(a),
        e = g[(i + 1) % 5] === b ? 1 : -1,
        h = simFaces[so[0]],
        si = h.indexOf(ma),
        se = h[(si + 1) % 5] === mb ? 1 : -1;
      if (!setFace(other[0], so[0], si - e * se * i, e * se)) return null;
      queue.push(other[0]);
    }
  }
  return fm.size === 24 && cm.size === 30 ? cm : null;
}
let cm = null;
for (let dir of [1, -1]) for (let t = 0; t < 5 && !cm; t++) cm = tryMap(t, dir);
if (!cm) throw Error("no map of tilings found");
// check: every json edge goes to a sim edge
for (const key of jE.keys()) {
  const [a, b] = key.split(",").map(Number),
    x = cm.get(a),
    y = cm.get(b);
  if (!simE.has(x < y ? x + "," + y : y + "," + x)) throw Error("edge not kept " + key);
}
const loops = Object.entries(src.loops).map(([id, L]) => {
  const corners = L.corners.map((c) => cm.get(c));
  const sides = [];
  for (let i = 0; i + 1 < corners.length; i++) {
    const a = corners[i],
      b = corners[i + 1],
      [p, k] = simE.get(a < b ? a + "," + b : b + "," + a)[0];
    // side k of pentagon p runs from its corner k to its corner k+1; say which way the loop goes
    sides.push([p, k, simFaces[p][k] === a ? 1 : -1]);
  }
  return { id, direction: L.direction, swapsSheets: L.swaps_sheets, corners, sides };
});
const data = {
  about:
    "The six loops of the FCC covering of Bring's surface, from computations/probes/fcc_covering_bring/six_loops.json, in the simulator's numbering. sides: [pentagon, side, +1 if the loop runs from corner side to corner side+1]. Made by scripts/gen-bring-fcc-loops.mjs.",
  source: "computations/probes/fcc_covering_bring/six_loops.json",
  baseCorner: cm.get(src.base_corner),
  note: src.note,
  loops,
};
const text = JSON.stringify(data, null, 1) + "\n";
if (process.argv.includes("--check")) {
  if (readFileSync(out, "utf8") !== text) {
    console.error("fcc_loops.json is out of date: run node scripts/gen-bring-fcc-loops.mjs");
    process.exit(1);
  }
} else writeFileSync(out, text);
console.log("six loops, base corner", data.baseCorner);
