import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-restriction-braided",
  title: "Restriction along a split vacuum in a braided monoidal category",
  cites: ["mueger2012-modular-categories", "haag-kastler1964", "haag1996", "egno2015"],
  tags: ["braided-monoidal", "muger-centre", "restriction", "vacuum", "conditional-expectation", "causal-presheaf"],
  proofs: ["prf:vacuum-restriction-braided"],
  lean: {
    ref: "qou:MathlibExt.MugerCentre.vacuum_restriction",
    validation: "leanok",
  },
  uses: ["meqou-annexes:rem:glossary-braided-monoidal-category"],
});
