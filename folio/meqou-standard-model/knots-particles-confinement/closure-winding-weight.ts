import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closure-winding-weight",
  title: "The torus weight of a closed braid",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.ClosureReebWeight.closure_winding_weight",
    validation: "leanok",
  },
  uses: ["prop:fermion-boson-knot-link", "meqou-foundations:def:weight-decomposition"],
  proofs: ["prf:closure-winding-weight"],
  tags: ["torus-weight", "winding", "torus-knot", "closed-braid"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-9y6i. The mathematical part of conj:fermion-boson-weight, with its two hypotheses made explicit. Lean: `lean/QOU/BraidsAndKnots/ClosureReebWeight.lean`; `turn_sign_iff_knot` there proves the spin form used in the conjecture block.",
    },
  ],
});
