import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transseries-sign-rule",
  lean: {
    ref: "qou:QOU.Observations.TransseriesDepthOne.transseries_sign_rule",
    validation: "leanok",
  },
  title:
    "The sign of a transseries is the sign of its leading coefficient, and smaller sectors cannot change it",
  tags: ["resurgence", "transseries", "sign", "leading-coefficient"],
  uses: ["meqou-geometry-and-mass:prop:transseries-leading-sign-rule", 
    "def:depth-one-transseries",
    "prop:transseries-instanton-beyond-all-orders",
  ],
  cites: ["ecalle1981", "costin2020"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "**Proved sorry-free** (bean `qou-tr5s`). `pos_iff_leadingCoeff` " +
        "(sign = sign of the leading coefficient), " +
        "`pos_add_iff_of_orderTop_lt` (the block's `lean.ref`: a remainder of " +
        "strictly later order does not change the sign) and `leadingCoeff_mul` " +
        "(leading coefficients multiply, over a ring without zero divisors).",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Intended consumer: the strangulation programme (epic `qou-gfsr`), where " +
        "the sign of a resummed quantity must be decided without evaluating its " +
        "instanton corrections. Stage 2 of `qou-tr5s` connects this sign rule to " +
        "the Écalle–Borel blocks; not done yet.",
    },
  ],
});
