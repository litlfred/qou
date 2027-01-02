import { proof } from "../../schema/builders";

export default proof({
  of: "prop:averages-inside-a-body",
  label: "prf:averages-inside-a-body",
  title: "Proof for averages inside a body",
  lean: { ref: "qou:QOU.BraidsAndKnots.SumOverJoinings.averages_inside_a_body", validation: "leanok" },
  uses: ["prop:averages-inside-a-body", "prop:two-eigenvalue-strand"],
});
