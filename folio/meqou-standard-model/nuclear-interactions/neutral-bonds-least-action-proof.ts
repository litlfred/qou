import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neutral-bonds-least-action",
  of: "prop:neutral-bonds-least-action",
  title: "Counting loops of strands",
  lean: { ref: "qou:QOU.Nuclear.NeutralBondsLeastAction.moved_eq_two_mul_cost_iff" },
  uses: ["prop:neutral-bonds-least-action"],
});
