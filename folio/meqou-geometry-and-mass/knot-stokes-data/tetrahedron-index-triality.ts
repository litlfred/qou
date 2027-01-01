import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetrahedron-index-triality",
  renamedFrom: ["meqou-annexes:prop:tetrahedron-index-triality"],
  title: "The threefold symmetry of the tetrahedron index",
  lean: { ref: "qou:QOU.QBeta.TetIndexModule.tetrahedron_index_triality" },
  proofs: ["prf:tetrahedron-index-triality"],
  uses: [],
  cites: ["garoufalidis2012", "dimofte-gaiotto-gukov2013"],
  tags: ["tetrahedron-index", "q-series", "triality", "stokes"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.TetIndexModule.tetrahedron_index_triality. Axioms propext, Classical.choice, Quot.sound at most. Issue #21162." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, tetrahedron-index cluster). Lean, sorry-free: `TetIndexModule.tetCoeff_rec1`, `tetCoeff_rec2` (part a), `TetIndexTriality.unique_of_rec` (b), `triality_holds` (c). Coefficients are finite sums `TetIndexDegree.tetCoeff`." },
  ],
});
