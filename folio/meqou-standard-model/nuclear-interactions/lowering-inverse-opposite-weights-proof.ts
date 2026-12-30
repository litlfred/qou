import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lowering-inverse-opposite-weights",
  of: "prop:lowering-inverse-opposite-weights",
  title: "Proof: An explicit inverse of the lowering operator between opposite weights",
  uses: ["prop:lowering-inverse-opposite-weights"],
  lean: { ref: "qou:QOU.Nuclear.LoweringBijective.lowering_every_item" },
});
