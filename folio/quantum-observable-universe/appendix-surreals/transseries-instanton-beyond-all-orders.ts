import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transseries-instanton-beyond-all-orders",
  lean: {
    ref: "qou:QOU.Observations.TransseriesDepthOne.abs_instanton_lt",
    validation: "not_checked",
  },
  title: "An instanton term is smaller than every perturbative term",
  tags: ["resurgence", "transseries", "instanton", "beyond-all-orders"],
  uses: ["def:depth-one-transseries"],
  cites: ["ecalle1981", "costin2020"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "**Proved sorry-free** (bean `qou-tr5s`). `exp_lt_powers` gives the " +
        "exponent comparison and `abs_instanton_lt` (the block's `lean.ref`) the " +
        "absolute-value comparison in the ordered Hahn series " +
        "(`HahnSeries.Lex`, via `abs_lt_abs_of_orderTop_ofLex`).",
    },
  ],
});
