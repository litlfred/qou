import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-absorption",
  title: "One closed diagram for production, scattering and annihilation",
  lean: {
    ref: "qou:MathlibExt.PairProduction.absorb_statement",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
  uses: ["prop:pair-carries-product", "meqou-foundations:def:categorical-trace"],
  proofs: ["prf:pair-absorption"],
  cites: ["joyal1993", "turaev1994"],
});
