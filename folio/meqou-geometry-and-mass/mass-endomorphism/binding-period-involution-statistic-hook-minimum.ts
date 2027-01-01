import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binding-period-involution-statistic-hook-minimum",
  title: "The minimal total hook length of a partition of $n$",
  lean: {
    ref: "qou:QOU.MassTheory.InvolutionStatisticHookMinimum.involution_statistic_hook_minimum",
    validation: "leanok",
  },
  uses: ["prop:binding-period-involution-statistic-small-n"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Promoted from rem:binding-period-involution-statistic-degree (bean qou-gdvu): the combinatorial half of that remark (the minimum of the total hook length, its closed form, the minimiser, the staircase value and the numbers n^2 - H_min(n) for n = 2..5). Lean over the natural numbers with Mathlib's YoungDiagram (QOU/MassTheory/InvolutionStatisticHookMinimum.lean). The remark keeps the reading of n^2 - H_min(n) as the degree for general n, which rests on the cited q-hook-length formula, and the n^{3/2} asymptotic. Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
  tags: ["involution-statistic", "hook-length", "staircase-partition", "young-diagram"],
});
