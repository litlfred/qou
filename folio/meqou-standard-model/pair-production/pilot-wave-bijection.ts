import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pilot-wave-bijection",
  title: "Bending loses nothing",
  lean: {
    ref: "qou:MathlibExt.PairProduction.bent_statement",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
  uses: ["meqou-foundations:def:pilot-wave"],
  proofs: ["prf:pilot-wave-bijection"],
  cites: ["abramsky-coecke2004"],
});
