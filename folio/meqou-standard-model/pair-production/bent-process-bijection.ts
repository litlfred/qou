import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bent-process-bijection",
  title: "Bending loses nothing",
  lean: {
    ref: "qou:MathlibExt.PairProduction.bent_statement",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
  uses: ["def:bent-process"],
  proofs: ["prf:bent-process-bijection"],
  cites: ["abramsky-coecke2004"],
});
