import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-lp",
  proofs: ["prf:confinement-lp"],
  title:
    "Confinement as linear program over the Hecke normal form basis",
  tags: [
    "linear-programming",
    "optimization",
    "confinement",
    "frobenius-dual",
    "gram-matrix",
    "minimum-action",
    "lp-duality",
  ],
  lean: {
    ref: "qou:QOU.Interactions.confinement_lp_statement",
    validation: "not_checked",
  },
  uses: ["prop:confinement-operator-selection"],
});
