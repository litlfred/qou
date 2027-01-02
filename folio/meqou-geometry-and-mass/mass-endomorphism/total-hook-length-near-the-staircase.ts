import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:total-hook-length-near-the-staircase",
  title: "The total hook length near the staircase",
  lean: { ref: "qou:QOU.BraidKnot.HookSum.two_mul_sum_hookZ_sub_hminClosed_ge" },
  proofs: ["prf:total-hook-length-near-the-staircase"],
  uses: ["prop:binding-period-involution-statistic-hook-minimum"],
  cites: ["macdonald1995"],
  tags: ["partitions", "hook-lengths", "staircase"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 14). Lean: item 1 two_mul_sum_hookZ_sub_hminClosed_ge (rows; hminClosed k r is S + r(k+1)); the columns follow by conjugation on the page. Item 2: staircase_two_mul_hookSum_sub and staircase_hookSum_eq_iff (HookSumElasticity), where the numbers u_i are differences of first-column hook lengths, equal to the differences of row lengths by betaR_sub_eq_rowLen_sub. That hminClosed is the minimum is the page of the minimum." },
  ],
});
