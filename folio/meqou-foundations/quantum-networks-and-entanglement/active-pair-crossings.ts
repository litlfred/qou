import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:active-pair-crossings",
  title: "Activating a pair needs at least eight crossings",
  lean: { ref: "qou:QOU.ActivationCost.activation_cost", validation: "not_checked" },
  uses: ["def:fixed-strand-q-ilp", "prop:pair-activation", "thm:borromean-word-minimal"],
  proofs: ["prf:active-pair-crossings"],
  tags: ["inactive-pair", "crossing-number", "borromean", "emission"],
});
