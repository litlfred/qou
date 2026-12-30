import { proof } from "../../schema/builders";

export default proof({
  label: "prf:period-weight-grading",
  of: "prop:period-weight-grading",
  title: "Proof of the period-weight grading",
  uses: ["prop:period-weight-grading"],
  lean: { ref: "qou:QOU.EightfoldWay.PeriodWeightGrading.period_weight_grading" },
});
