import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binding-period-involution-statistic-small-n",
  title: "The involution-statistic identity for $n = 3, 4, 5$, checked shape by shape",
  lean: {
    ref: "qou:QOU.Mass.BindingInvolutionStatistic.binding_period_involution_statistic",
  },
  uses: ["prop:binding-period-involution-statistic"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "New block (owner standing rule 2026-12-11, rule 4): the part of prop:binding-period-involution-statistic that Lean proves. lean.ref QOU.Mass.BindingInvolutionStatistic.binding_period_involution_statistic (binding-period-involution-statistic.lean) bundles balanced_hook_dims_three/_four/_five (hook-length check of every $d_\\lambda$ and their sum), binding_period_involution_statistic_three/_four/_five and the involution counts 4, 10, 26. Over any CommRing with q a unit; sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
  tags: ["involution-statistic", "rsk", "major-index", "hook-length", "kernel-decided"],
});
