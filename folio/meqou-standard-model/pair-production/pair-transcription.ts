import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-transcription",
  title: "Transcription of a pair",
  lean: {
    ref: "qou:MathlibExt.PairProduction.map_pairOf",
    validation: "leanok",
  },
  tags: ["category-theory", "pair-production", "transcription"],
  uses: ["prop:pair-carries-product"],
  proofs: ["prf:pair-transcription"],
});
