import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kesten-fusion-gap",
  lean: {
    ref: "qou:QOU.FluidDynamics.KestenFusionGap.kesten_fusion_gap",
    validation: "not_checked",
  },
  title: "The Kesten gap of the fusion half-line is the quantum pressure",
  uses: ["prop:kesten-amenability", "prop:discrete-quantum-pressure", "rem:fusion-graph-reeb-laplacian"],
  cites: ["kesten1959", "popa1994", "banica1998-quantum-subfactors"],
  tags: ["kesten", "amenability", "fusion-graph", "quantum-pressure", "fluid-dynamics"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "The equivalence 'amenable iff the norm equals the dimension', and the fact that the norm is the supremum of " +
        "the Rayleigh quotients, are now proved in prop:kesten-amenability (bean qou-kest). They replace the citation " +
        "recorded in the note of 2026-12-13.",
    },
    {
      kind: "note",
      date: "2026-12-13",
      body:
        "Owner request 2026-12-13 (\"write kesten in braided monoidal. update paper. prove " +
        "assertions in lean\"). Lean modules `QOU/FluidDynamics/KestenFusionGap.lean` (ordered commutative ring) and " +
        "`QOU/Transcendental/Realisation/KestenNormRealisation.lean` (the norm), sorry-free, " +
        "axioms propext, Classical.choice, Quot.sound: (a) `schur_rayleigh`, `schur_abs_rayleigh`, " +
        "`fusionCut_upper_dX`, `fusionNorm_le`; (b) `path_rayleigh_sharp`, `path_abs_rayleigh_le_two`, " +
        "`halfLineCut_located` (rate 2/(n+1)), `halfLineCut_contains_two`, `halfLineNorm_eq_two`; (c) " +
        "`kesten_gap_mul`, `kesten_gap_pos` (the identification with -Q_n is cited from part (f) of " +
        "prop:discrete-quantum-pressure); (d) " +
        "`kesten_ratio_sq_add`, `kesten_ratio_unit`. Owner 2026-12-13 (\"formalize all. some will want the norm\"): " +
        "the norm is a located cut first, then its real point. The equivalence 'amenable iff equality' is cited (Kesten, Popa, " +
        "Banica Thm 6.1), not proved. Bean qou-amvo.",
    },
  ],
});
