import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-pairing-forms",
  title: "Equivalent forms of the pairing",
  tags: ["category-theory", "ribbon", "pairing", "dirac", "pre-transcription"],
  lean: { ref: "qou:MathlibExt.CategoricalPairing.pairing_forms", validation: "not_checked" },
  uses: ["def:categorical-pairing", "def:categorical-interaction", "def:categorical-time", "prop:braiding-dirac-twist-defect"],
  proofs: ["prf:categorical-pairing-forms"],
  cites: ["turaev1994"],
});
