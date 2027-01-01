import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:laurent-period-weight-grading",
  title: "Formal period-weight grading on $R[T, T^{-1}]$ and unit realisations $T \\mapsto \\pi$",
  lean: {
    ref: "qou:QOU.EightfoldWay.PeriodWeightGrading.period_weight_grading",
    validation: "leanok",
  },
  uses: [],
  cites: ["kontsevich-zagier2001"],
  tags: ["periods", "transcendental", "laurent-polynomial", "betti-measure", "ring-first"],
});
