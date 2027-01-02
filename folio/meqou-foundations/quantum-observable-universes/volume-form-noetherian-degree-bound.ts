import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:volume-form-noetherian-degree-bound",
  renamedFrom: ["prop:volume-form-degree-bound"],
  title: "The first derivatives of a volume form bound its degree by three",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.DegreeThreeReason.derivatives_bound_degree",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:volume-form-noetherian-degree-bound"],
  cites: ["berger-marconnet2006", "dubois-violette2007-multilinear"],
  tags: ["volume-form", "noetherian", "derivation-quotient", "ring-first"],
});
