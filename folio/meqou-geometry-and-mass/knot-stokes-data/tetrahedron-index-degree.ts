import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetrahedron-index-degree",
  renamedFrom: ["meqou-annexes:prop:tetrahedron-index-degree"],
  title: "The lowest degree of the tetrahedron index",
  lean: { ref: "qou:QOU.QBeta.TetIndexModule.tetrahedron_index_degree" },
  proofs: ["prf:tetrahedron-index-degree"],
  uses: ["prop:tetrahedron-index-triality"],
  cites: ["garoufalidis2012"],
  tags: ["tetrahedron-index", "q-series", "degree", "stokes"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.TetIndexModule.tetrahedron_index_degree. Axioms propext, Classical.choice, Quot.sound at most. Issue #21162." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, tetrahedron-index cluster). Lean, sorry-free: `TetIndexTriality.tet_degree_bound_proved` with `TetIndexDegree.deg2_nonneg` (part a), `deg2_C0` and `tet_cone_lead` (b), `TetIndexTriality.tetCoeff_eq` (c), `deg2_cases` (the three cones)." },
  ],
});
