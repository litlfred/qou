import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-convolution-log-additive",
  title: "Unipotent knot convolution operators: the logarithm is additive under connected sum, and the figure-eight operator is the exponential of its logarithm",
  lean: { ref: "qou:QOU.Observations.KnotConvolutionOperator.logOp_connSum",
    validation: "not_checked",
  },
  uses: ["prop:gm-formal-logarithm", "prop:gm-formal-exponential", "prop:coloured-jones-q-holonomic"],
  cites: ["habiro2000", "masbaum2003"],
  proofs: ["prf:knot-convolution-log-additive"],
  tags: ["coloured-jones", "convolution-operator", "formal-logarithm", "formal-exponential", "connected-sum", "figure-eight-knot", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/KnotConvolutionLog.lean (with KnotConvolutionOperator.lean and KnotConvolutionHabiro41.lean, all in namespace QOU.Observations.KnotConvolutionOperator), no sorry and no axiom. The operators, their action, act_comp and the centrality act_mul_left / act_mul_right are ConvOp.* in KnotConvolutionOperator.lean; ofJones_connSum is the step from a multiplicative family to a composite. Part 1 is logOp_comp, with the connected-sum form logOp_connSum (named by lean.ref). Part 2 is expOp_logOp, logOp_expOp and expOp_add. Part 3 is habiroJ41R_one_one, map_habiroJ41R, isUnipotent_habiroOp41 and habiroOp41_eq_expOp_logOp (KnotConvolutionHabiro41.lean); habiroJ41R_inv identifies the sum with habiroJ41. The values at colours 1 and 2 and at q^N = 1 in the closing paragraph are habiroJ41_one, habiroJ41_two and habiroJ41_at_root. The base ring is a commutative ring with Algebra ℚ K, not a field. That Habiro's sum is the coloured Jones polynomial of 4₁, and that every knot's coloured Jones scalars are unipotent, are not formalised." },
  ],
});
