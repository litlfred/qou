import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-split-sign-is-label",
  of: "prop:nucleon-split-sign-is-label",
  title: "Proof: The sign of the sector-mass split is the choice of the line that carries the down quark",
  uses: ["prop:nucleon-split-sign-is-label", "prop:nucleon-word-sector-trace"],
  lean: { ref: "qou:QOU.Nuclear.NPSplittingSign.nucleon_split_sign_every_item" },
});
