import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fold-does-not-separate-antimatter",
  title: "The diagram fold does not separate matter from antimatter",
  uses: [
    "meqou-foundations:prop:hecke-diagram-fold-half-twist",
    "def:electron-knot",
    "def:positron-knot",
    "def:borromean-baryon",
  ],
  proofs: ["prf:fold-does-not-separate-antimatter"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FoldMatter.fold_matter",
    validation: "leanok",
  },
  tags: ["type-b-folding", "hecke-algebra", "matter-antimatter", "negative-result"],
});
