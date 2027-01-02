import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gluing-defect-of-a-sum-cable",
  title: "The defect of gluing along a sum of channels",
  lean: { ref: "qou:QOU.MTower.MixedCableTrace.cable_two_mul_defect" },
  proofs: ["prf:gluing-defect-of-a-sum-cable"],
  uses: ["prop:cut-of-markov-trace-through-cable"],
  tags: ["trace", "cable", "direct-sum", "chebyshev-inequality"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 6). Lean (QOU/MassTheory/MTower): cable_two_mul_defect in MixedCableTrace is (b). qTrRight_piece and qTrRight_glued_scalars are the last three formulas of (a); the first is a step in the proof of cable_two_mul_defect. In MixedCableCovariance, cat_glued_mul_of_const is (c) for the sums in (a), with A constant; the case of B is the same by symmetry. There two_channel_counterexample is the example over the integers, and glued_ge_of_similarly_ordered is the sign. No braiding is used." },
  ],
});
