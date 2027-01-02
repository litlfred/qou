import { remark } from "../../schema/builders";

export default remark({
  label: "rem:linking-words-particle-reading",
  title: "The particles behind the words of the linking proposition",
  interprets: "prop:linking-does-not-fix-charge",
  tags: ["appendix", "standard-model", "linking-number"],
  uses: [
    "prop:linking-does-not-fix-charge",
    "meqou-standard-model:def:electron-knot",
    "meqou-standard-model:def:categorical-proton",
  ],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_qdiff_branch_chiral_words_furey_probe.py",
    witness:
      "computations/eightfold_way/eightfold-qdiff-branch-chiral-words-furey.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
});
