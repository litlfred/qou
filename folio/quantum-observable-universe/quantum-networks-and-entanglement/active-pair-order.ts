import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:active-pair-order",
  title: "The order of the nucleon states with active pairs",
  lean: { ref: "qou:QOU.ActivePairOrder.active_pair_order", validation: "not_checked" },
  uses: ["def:fixed-strand-q-ilp", "def:confined-particle", "prop:active-pair-crossings"],
  proofs: ["prf:active-pair-order"],
  tags: ["inactive-pair", "octet", "isospin", "action", "excited-state"],
});
