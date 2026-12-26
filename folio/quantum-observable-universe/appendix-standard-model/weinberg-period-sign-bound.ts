import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weinberg-period-sign-bound",
  title: "In the cleared one-loop law a period with 109 t > 9 α⁻¹ forces a negative sin²θ_W",
  lean: { ref: "qou:QOU.StandardModel.WeinbergPeriodFiniteLimit.sin2_neg_of_period_large" },
  uses: ["prop:weinberg-period-candidates"],
  tags: ["electroweak", "weinberg-angle", "unification-period", "ordered-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers WeinbergPeriodFiniteLimit (bean qou-mr0u, F5 of the N-table re-sweep). The archimedean steps (the Sweedler period is unbounded near q = 1; exclusion on the family) live in QOU.Transcendental.StandardModel.WeinbergPeriodFiniteLimit and are not cited here. Sorry-free, no measured value." },
  ],
});
