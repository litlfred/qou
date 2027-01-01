import { proof } from "../../schema/builders";

export default proof({
  label: "prf:finite-q-product-shift-and-weyl-square",
  of: "prop:finite-q-product-shift-and-weyl-square",
  title: "Proof: Finite q-products and the first pentagon terms",
  uses: ["prop:finite-q-product-shift-and-weyl-square"],
  lean: { ref: "qou:QOU.EightfoldWay.ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.weyl_qbinomial_and_pentagon_defect" },
});
