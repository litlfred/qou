import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exchange-parity",
  title: "Odd exchanges multiply, even exchanges do not",
  lean: {
    ref: "qou:MathlibExt.PairProduction.exchange_statement",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
  uses: ["meqou-foundations:def:categorical-pairing", "meqou-foundations:def:categorical-interaction", "def:categorical-pair-production", "prop:pair-carries-product"],
  proofs: ["prf:exchange-parity"],
  cites: ["joyal1993", "turaev1994"],
});
