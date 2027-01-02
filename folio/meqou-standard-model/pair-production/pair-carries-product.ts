import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-carries-product",
  title: "The pair carries the product",
  lean: {
    ref: "qou:MathlibExt.PairProduction.pair_statement",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription", "key-result"],
  uses: ["def:categorical-pair-production", "prop:pilot-wave-bijection", "meqou-foundations:prop:pilot-waves-joined"],
  proofs: ["prf:pair-carries-product"],
  cites: ["abramsky-coecke2004"],
});
