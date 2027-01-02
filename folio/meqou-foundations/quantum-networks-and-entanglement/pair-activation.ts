import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-activation",
  title: "One loop round an inactive pair activates it",
  lean: { ref: "qou:QOU.PairActivation.pair_activation_all", validation: "not_checked" },
  uses: ["def:fixed-strand-q-ilp", "prop:hecke-relations-from-braiding"],
  proofs: ["prf:pair-activation"],
  tags: ["inactive-pair", "emission", "crossing", "singlet"],
});
