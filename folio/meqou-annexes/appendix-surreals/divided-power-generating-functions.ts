import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:divided-power-generating-functions",
  title:
    "Exponential generating functions in divided powers: products, cumulants, " +
    "involutions and the Todd series over a commutative ring",
  tags: [
    "surreals",
    "commutative-ring",
    "divided-powers",
    "constructivist",
    "generating-functions",
  ],
  lean: {
    ref: "qou:DividedPowers.divided_power_generating_functions",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:dp-generating-functions-and-cumulants", "thm:divided-power-exp-log"],
  cites: ["berthelot1974"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body: "Lean: MathlibExt/RingTheory/DividedPowers/ExpLog.lean (dpSeries_mul, derivative_dpSeries, dpSeries_eq_egf, exp_eq_rescale_exp, moment_cumulant_ode, involution_ode, todd_mul_oneSubExpNeg). No sorry; axioms propext, Classical.choice, Quot.sound. The B'_n solution of the Todd recursion over Q was checked in exact rational arithmetic for n <= 11, not in Lean. Presentation follows the owner's convention of 2026-11-29: divided-power form first, exp form second.",
    },
    {
      kind: "note",
      date: "2026-12-26",
      body: "The B'_n solution of the Todd recursion is now proved in Lean for all n: `QOU.QBeta.ToddDilogExpansion.bernoulli'_isToddSeq` in QOU/Nuclear/ToddDilogExpansion.lean.",
    },
  ],
});
