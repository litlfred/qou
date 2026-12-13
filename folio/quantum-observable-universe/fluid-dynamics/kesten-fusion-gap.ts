import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kesten-fusion-gap",
  lean: {
    ref: "qou:QOU.FluidDynamics.KestenFusionGap.kesten_fusion_gap",
    validation: "not_checked",
  },
  title: "A Kesten gap for fusion graphs, and the quantum pressure as its size",
  uses: ["prop:discrete-quantum-pressure", "rem:fusion-graph-reeb-laplacian"],
  cites: ["kesten1959", "popa1994", "banica1998-quantum-subfactors"],
  tags: ["kesten", "amenability", "fusion-graph", "quantum-pressure", "fluid-dynamics"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-13",
      body:
        "Owner request 2026-12-13 (\"write kesten in braided monoidal. update paper. prove " +
        "assertions in lean\"). Lean module `QOU/FluidDynamics/KestenFusionGap.lean`, sorry-free, " +
        "axioms propext, Classical.choice, Quot.sound: (a) `schur_rayleigh`; (b) " +
        "`path_rayleigh_le_two`, `path_rayleigh_const`; (c) " +
        "`kesten_gap_mul`, `kesten_gap_pos`, `kesten_gap_eq_neg_pressure`; (d) " +
        "`kesten_ratio_sq_add`. The equivalence 'amenable iff equality' is cited (Kesten, Popa, " +
        "Banica Thm 6.1), not proved. Bean qou-amvo.",
    },
  ],
});
