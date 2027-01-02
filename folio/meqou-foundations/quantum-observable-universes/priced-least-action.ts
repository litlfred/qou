import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:priced-least-action",
  title: "With a price for each crossing, least action compares crossings first",
  lean: {
    ref: "qou:QOU.LeastAction.PricedOrder.priced_least_action",
    validation: "not_checked",
  },
  uses: [
    "def:dequantised-action",
    "prop:braiding-dirac-twist-defect",
  ],
  proofs: ["prf:priced-least-action"],
  tags: ["least-action", "integer-program", "selection-rule"],
});
