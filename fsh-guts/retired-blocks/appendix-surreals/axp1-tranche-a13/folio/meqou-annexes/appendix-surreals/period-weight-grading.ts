import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:period-weight-grading",
  title: "The period symbol as a Laurent variable: loop count is minus the period weight",
  lean: { ref: "qou:QOU.EightfoldWay.PeriodWeightGrading.period_weight_grading" },
  uses: ["meqou-foundations:prop:laurent-period-weight-grading", "rem:transcendental-accounting", "prop:meson-quotient-genus-reading"],
  cites: ["kontsevich-zagier2001"],
  tags: ["appendix-surreals", "periods", "transcendental", "alpha-em", "meson", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.PeriodWeightGrading.period_weight_grading. Axioms propext, Classical.choice, Quot.sound at most. Issue #21147." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 4). Covers PeriodWeightGrading. The weight −1 per loop comes from the Betti-route measure 1/(p·b₁), a named choice; the trace forces nothing. The archimedean step T ↦ π is an evaluation at an arbitrary unit of a target ring; the ℝ realisation π = Real.pi is not in this module. Sorry-free; CommRing R, LaurentPolynomial R[T;T⁻¹], no ℝ." },
  ],
});
