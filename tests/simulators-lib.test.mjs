// node --test tests/simulators-lib.test.mjs   (or: bun test tests/simulators-lib.test.mjs)
//
// The simulator library's Node-side surface: the qou-mesh engine wrapper and
// the provenance formatter. The browser side (QouSim, headless.mjs) is
// exercised by `node scripts/figure-from-simulator.mjs --check`.
import { test } from "node:test";
import assert from "node:assert/strict";
import { loadQouMesh } from "../simulators/lib/qou-mesh.mjs";

await import("../simulators/lib/figure-provenance.js");
const P = globalThis.QouFigureProvenance;

test("qou-mesh loads and lists its rings", async () => {
  const qm = await loadQouMesh();
  assert.match(qm.version, /^\d+\.\d+\.\d+$/);
  assert.deepEqual(qm.moduli, [7, 12, 101, 257, 65537]);
  assert.throws(() => qm.mesh({ modulus: 13, kind: "bring" }), RangeError);
});

test("Bring's graph: 30 vertices, 60 edges, Foster's theorem holds", async () => {
  const qm = await loadQouMesh();
  const m = qm.mesh({ modulus: 101, kind: "bring" });
  try {
    assert.equal(m.size, 30);
    assert.equal(m.edges().length, 60);
    assert.ok(m.neighbours().every((n) => n.length === 4));
    const f = m.foster();
    assert.equal(f.sum, f.expected);
    // The exact resistance and its residue agree: p/q = residue in Z/101.
    const r = m.resistance(0, 1);
    const [p, q] = r.exact.split("/").map(BigInt);
    assert.equal((q * BigInt(r.residue) - p) % 101n, 0n);
  } finally {
    m.free();
  }
});

test("pressure step: energy check holds on a symmetric mesh", async () => {
  const qm = await loadQouMesh();
  const m = qm.mesh({ modulus: 101, kind: "grid", cols: 4, rows: 3 });
  try {
    assert.ok(m.setQ(3));
    assert.equal(m.qOrder(), 100);
    m.setRule("pressure").setAmplitude(Array.from({ length: m.size }, (_, i) => i + 1));
    assert.equal(m.step(5), 5);
    assert.equal(m.steps, 5);
    const e = m.energyCheck();
    assert.equal(e.dirichlet, e.twiceSumA2Q);
  } finally {
    m.free();
  }
});

test("braid: sigma1 sigma2 sigma1 on 3 strands", async () => {
  const qm = await loadQouMesh();
  const b = qm.braid({ strands: 3, word: [1, 2, 1], gamma: [1, 2, 3], q: 3 });
  assert.equal(b.letters, 3);
  assert.equal(b.pure, false);
  assert.deepEqual(b.perm, [2, 1, 0]);
  assert.throws(() => qm.braid({ strands: 2, word: [3] }), /braid/);
});

test("provenance: sceneUrl and generatedWith are stable", () => {
  const rec = {
    $schema: P.SCHEMA, id: "fig:example", title: "Example",
    generator: { kind: "simulator", ref: "sim:facet-split-net", title: "Facet split net", path: "simulators/facet_split_net.html", commit: "1a2b3c4d5e" },
    view: "net-depth-2", params: { view: "net", depth: 2, q: 1.1 }, seed: null, lean: [], empiricalInputs: false,
    output: { path: "figures/example.svg", sha256: "0123456789abcdef" }, generatedAt: "2026-12-07T00:00:00Z",
  };
  assert.deepEqual(P.validate(rec), []);
  assert.equal(P.sceneUrl(rec), "simulators/facet_split_net.html?depth=2&q=1.1&view=net");
  assert.equal(P.generatedWith(rec),
    "Generated with: Facet split net (sim:facet-split-net), view net-depth-2, depth = 2, q = 1.1, view = net; " +
    "simulators/facet_split_net.html at 1a2b3c4; no random seed; output sha256 0123456789ab; 2026-12-07.");
});
