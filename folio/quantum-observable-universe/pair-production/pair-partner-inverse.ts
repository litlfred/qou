import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-partner-inverse",
  title: "The partner is the inverse",
  lean: {
    ref: "qou:MathlibExt.PairProduction.partner_forced",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
  uses: ["prop:pair-carries-product"],
  proofs: ["prf:pair-partner-inverse"],
});
