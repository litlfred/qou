import { test } from "node:test";
import assert from "node:assert/strict";
import * as P from "../simulators/lib/particles.mjs";

test("words mirror the Lean theorems", () => {
  const w = (id) => P.particle(id).word;
  assert.equal(P.writhe(w("electron").letters), 3);
  assert.equal(P.writhe(w("tau").letters), 5);
  assert.equal(P.components(3, w("muon").letters), 2);
  assert.equal(P.components(3, [1, -2, 1, -2, 1, -2]), 3);
});

test("nuclide names", () => {
  for (const t of ["4He", "He4", "he-4", "^4He", "alpha"]) assert.equal(P.nuclide(t).name, "4He");
  assert.equal(P.nuclide("U238").n, 146);
  assert.deepEqual(P.LIGHT_NUCLEI.map((x) => x.name), ["2H", "3H", "3He", "4He"]);
  assert.throws(() => P.nuclide("N"));
});
