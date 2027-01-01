import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electroweak-boson-linking-count",
  of: "prop:electroweak-boson-linking-count",
  title: "Proof that the linked electroweak vector bosons are the three massive ones",
  uses: ["prop:electroweak-boson-linking-count", "ident:electroweak-higgs-torus-link-triplet"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.massive_vector_linked",
    validation: "not_checked",
  },
});
