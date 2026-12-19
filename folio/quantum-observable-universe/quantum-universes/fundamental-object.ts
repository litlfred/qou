import { definition } from "../../schema/builders";

export default definition({
  label: "def:fundamental-object",
  defines: ["fundamental-object", "vacuum-algebra"],
  title: "Fundamental object",
  lean: { ref: "qou:QOU.FundamentalObject", validation: "not_checked" },
  uses: ["def:rigid-monoidal-category"],
  examples: ["ex:fundamental-object-su2", "ex:vacuum-algebra-quantum-plane"],
  cites: ["deligne1990", "zhang1998"],
  tags: [
    "category-theory",
    "fundamental-object",
    "self-dual",
    "tannaka-krein",
  ],
});
