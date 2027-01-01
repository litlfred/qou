import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:partition-a-function-euler-characteristic",
  renamedFrom: ["prop:delta-lambda-dt-index-unification"],
  title: "Unconditional graded Euler characteristic and conjugate-partition sign identity for $\\Delta_\\lambda$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.dtEuler_eq_deltaLambda_unconditional",
    validation: "leanok",
  },
  uses: ["rem:valuation-degree-blindness", "prop:fake-degree-euler-parity"],
  proofs: ["prf:partition-a-function-euler-characteristic"],
  tags: ["partition", "a-function", "euler-characteristic", "conjugate-partition"],
});
