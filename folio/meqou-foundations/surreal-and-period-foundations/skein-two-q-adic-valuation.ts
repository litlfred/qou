import { definition } from "../../schema/builders";

export default definition({
  label: "def:skein-two-q-adic-valuation",
  renamedFrom: ["def:two-q-adic-valuation"],
  defines: ["two-q-adic-valuation"],
  title: "The $\\{2\\}_q$-adic valuation on the Laurent Skein ring $\\mathbb{Z}[q^{\\pm 1}]$",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.TwoQAdicValuation",
    validation: "trivial",
  },
  uses: [],
  tags: ["contact-order", "adic-valuation", "skein-module", "divisor"],
});
