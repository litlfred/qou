import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exponent-sum-not-hecke-grading",
  of: "prop:exponent-sum-not-hecke-grading",
  title: "Proof of in any graded ring a homogeneous element satisfying the Hecke quadratic has degree zero, so the exponent sum of braid words is not a grading of the Hecke algebra",
  lean: { ref: "qou:QOU.StandardModel.NeutralLineNotHecke.neutral_line_iff_signed_idempotent" },
  uses: ["prop:exponent-sum-not-hecke-grading"],
});
