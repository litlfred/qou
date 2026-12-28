import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-total-charge",
  title: "A pair from the vacuum has total charge zero",
  lean: {
    ref: "qou:MathlibExt.PairProduction.charge_statement",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
  uses: ["def:categorical-pair-production"],
  proofs: ["prf:pair-total-charge"],
});
