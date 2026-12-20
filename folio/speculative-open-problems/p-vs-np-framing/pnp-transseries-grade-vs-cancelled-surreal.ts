import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pnp-transseries-grade-vs-cancelled-surreal",
  title: "Exponential transseries bandwidth separation ($3^{3n} \\succ n^k$) versus cancelled $2^n$ surreal ratios",
  interprets: "rem:p-vs-np-event-horizon",
  lean: {
    ref: "qou:QOU.InformationTheory.SurrealBudgetGrade",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.InformationTheory.SurrealBudgetGrade (not_polyBounded_of_superPoly, physical_cost_not_polyBounded), QOU.InformationTheory.PhysicalIntractability (no_poly_bandwidth_decider_of_exp, steps_superPoly_of_info), QOU.InformationTheory.SkeinSurrealGrade (birthdayShadow_lt_omega0, level_gap), QOU.InformationTheory.SkeinHorizonLowerBound (bean qou-0pd5), and QOU.InformationTheory.SkeinInfoLowerBound.",
    },
  ],
  uses: [
    "rem:p-vs-np-event-horizon",
    "quantum-observable-universe:prop:p-bandwidth-bound",
    "quantum-observable-universe:thm:geometry-of-incompleteness",
    "quantum-observable-universe:prop:skein-transseries-grade-and-counting-decision-barrier",
  ],
  cites: ["conway1976"],
  tags: ["P-vs-NP", "transseries", "surreal", "bandwidth-bound", "rung-1b"],
});
