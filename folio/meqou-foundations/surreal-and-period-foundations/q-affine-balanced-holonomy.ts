import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-affine-balanced-holonomy",
  renamedFrom: ["prop:balanced-holonomy-exclusion", "prop:collatz-no-cycles"],
  title: "Balanced-holonomy exclusion and periodic-orbit classification for $\\mathcal{C}_q$ on $\\mathbb{Z}[q^{\\pm 1}]$",
  lean: {
    ref: "qou:QOU.AppendixSurreals.BalancedHolonomyExclusion.balanced_holonomy_exclusion_and_classification",
    validation: "leanok",
  },
  proofs: ["prf:q-affine-balanced-holonomy"],
  uses: ["def:skein-two-q-adic-valuation"],
  tags: ["laurent-polynomial", "periodic-cycle", "coprimality", "q-integer"],
});
