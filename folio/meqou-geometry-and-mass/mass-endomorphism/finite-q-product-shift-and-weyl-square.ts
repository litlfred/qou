import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:finite-q-product-shift-and-weyl-square",
  title: "The shift equation of finite q-products and the square of a q-commuting sum",
  lean: { ref: "qou:QOU.EightfoldWay.ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.qPochhammerTrunc_functional_eq_and_depth3" },
  proofs: ["prf:finite-q-product-shift-and-weyl-square"],
  uses: ["def:quantum-dilogarithm-disambiguation"],
  cites: ["faddeev_kashaev1994"],
  tags: ["quantum-dilogarithm", "q-pochhammer", "weyl-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 3 of ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog (qou-reya). Item 3 is weyl_qbinomial_and_pentagon_defect, stated in Lean for 2 by 2 matrices; the narrative argument holds in any algebra. The partial-sum statement is frobeniusPartialSum_truncation_and_tail_sensitivity. Sorry-free; CommRing." },
  ],
});
