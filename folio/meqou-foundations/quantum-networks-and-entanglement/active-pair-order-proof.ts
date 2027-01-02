import { proof } from "../../schema/builders";

export default proof({
  label: "prf:active-pair-order",
  of: "prop:active-pair-order",
  title: "Proof: the order of the nucleon states with active pairs",
  uses: ["prop:active-pair-order", "prop:active-pair-emission-test"],
  lean: { ref: "qou:QOU.ActivePairOrder.active_pair_order" },
});
