import { definition } from "../../schema/builders";

export default definition({
  label: "def:observable-subcategory",
  defines: ["observable-subcategory"],
  title: "Observable subcategory $\\mathrm{Bun}^{\\circ}(\\mathbb{P}(V))$",
  tags: [
    "observable-subcategory", "bundle-category",
    "degree-zero", "frobenius-pairing",
  ],
  lean: { ref: "qou:QOU.Observable",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:rem:bundle-category",
    "def:jet-horizon",
    "meqou-foundations:def:observation",
  ],
});
