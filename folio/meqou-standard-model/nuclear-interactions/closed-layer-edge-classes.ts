import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-layer-edge-classes",
  title: "The bonds of a closed layer around a tetrahedron",
  lean: { ref: "qou:QOU.Nuclear.ClosedLayer.edge_sum_eq_layerEdgeEnergy" },
  proofs: ["prf:closed-layer-edge-classes"],
  uses: ["prop:fcc-octahedral-holes"],
  tags: ["fcc-lattice", "tetrahedra", "octahedra", "counting"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, FCC cluster). Lean, sorry-free: `ClosedLayer.edge_sum_eq_layerEdgeEnergy`: for every function s(t, o) with values in a commutative ring, the sum over ordered pairs of neighbours of L_n is twice 6 s(1,0) + 12(n-1) s(0,1) + 12n(n-1) s(1,1) + 2(n-1)(2n-3)(n+1) s(2,2); taking s to be an indicator gives the table. The counts before simplification are `edge_sum`. In Lean the twelve neighbour directions are a list, and the tetrahedra are by definition those inscribed in unit cubes. The number of points of L_n is commentary: it was checked by computer for n <= 7 and follows from the description by s in the proof; the closed values are in `FccLayerOscillatorCount.closures`." },
  ],
});
