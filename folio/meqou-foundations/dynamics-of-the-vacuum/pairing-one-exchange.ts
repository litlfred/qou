import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pairing-one-exchange",
  title: "The pairing with one exchange",
  tags: ["category-theory", "ribbon", "pairing", "dirac", "pre-transcription"],
  lean: { ref: "qou:MathlibExt.CategoricalPairing.one_exchange", validation: "not_checked" },
  uses: ["def:categorical-pairing", "prop:braiding-dirac-twist-defect"],
  proofs: ["prf:pairing-one-exchange"],
  cites: ["turaev1994"],
});
