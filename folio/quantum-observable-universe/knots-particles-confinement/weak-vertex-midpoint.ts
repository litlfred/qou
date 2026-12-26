import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-vertex-midpoint",
  title: "The weak vertex is a scalar multiple of the symmetric crossing $\\tfrac12(\\sigma + \\sigma^{-1})$",
  lean: { ref: "qou:QOU.QuarkState.WeakVertexMidpoint.weakVertex_eq_midpoint_of_one_lt",
    validation: "not_checked",
  },
  uses: ["prop:weak-vertex-left-projector"],
  cites: ["jones1987"],
  proofs: ["prf:weak-vertex-midpoint"],
  tags: ["weak", "chirality", "hecke-letter", "symmetric-crossing", "left-line"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Confinement Lean module with no block (bean qou-luez, epic qou-qm2d). Module: lean/QOU/Confinement/WeakVertexMidpoint.lean (with WeakVertexInverseLetter.lean and ChiralityParityOfCrossing.lean), no sorry and no axiom. Part 1 is QOU.QuarkState.WeakVertexMidpoint.weakVertex_eq_midpoint_of_one_lt (|q| > 1, the lean.ref) and weakVertex_eq_midpoint_of_not_one_lt (|q| ≤ 1), through oneSidedL_eq_midpoint / oneSidedR_eq_midpoint and grading_eq_midpoint; part 2 is QOU.QuarkState.WeakVertexInverseLetter.weakVertex_inverse_letter (with rightLine_mirror); part 3 is QOU.QuarkState.ChiralityParity.iotaSpan_odd_iff, spanElt_eq_symCrossing_of_odd and iotaSpan_even_iff. Lean is over [Field K] with division (ring-first strangler); parts 1 and 2 need the order only for |q|. ι is defined on coefficient pairs (iotaSpan); that it is an algebra automorphism is not used or proved here." },
  ],
});
