import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-inactive",
  title: "When two processes make nothing",
  lean: {
    ref: "qou:MathlibExt.PairProduction.pairOf_eq_smul_iff",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
  uses: ["prop:pair-carries-product"],
  proofs: ["prf:pair-inactive"],
});
