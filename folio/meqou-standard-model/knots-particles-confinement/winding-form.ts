import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:winding-form",
  title: "The winding form of a closed braid",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.WindingForm.winding_form",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:prop:oriented-closed-braid-winding-form", "prop:closure-winding-weight", "meqou-foundations:def:fermion-boson-decomposition", "meqou-foundations:def:reeb-time-loop", "meqou-foundations:def:reeb-thermal-circle"],
  proofs: ["prf:winding-form"],
  tags: ["torus-weight", "winding", "closed-braid", "torus-knot"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-9y6i. Lean: `lean/QOU/BraidsAndKnots/WindingForm.lean`. `closureForm_weight_zero_iff` proves that the adjoint action is the only circle that gives weight zero to every closed braid, `weight_eq_zero` and `braid_weight_eq_zero` that no weight on objects or on the braid group gives the rule. The gradings hold for O_q(SL_n), all n (`lean/CompactQuantumMetrics/OqSLTorusWeights.lean`).",
    },
  ],
});
