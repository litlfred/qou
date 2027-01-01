import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:divided-power-exp-log",
  title:
    "Divided-power exponential and logarithm over a commutative ring: " +
    "$1 - q^{-1}$ and $\\ln q$ without factorials",
  tags: [
    "surreals",
    "commutative-ring",
    "divided-powers",
    "constructivist",
    "jackson-chart",
  ],
  lean: {
    ref: "qou:QOU.AppendixSurreals.DividedPowerExpLog.divided_power_exp_log",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:dp-exponential-and-logarithm", "thm:denominator-free-commring-formulations"],
  cites: ["berthelot1974"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body: "Lean: MathlibExt/RingTheory/DividedPowers/ExpLog.lean (exp_mul_exp_neg, coeff_oneSubExpNeg, mul_oneSubExpNeg_sq_eq_iff, derivative_exp, pdLog_ode), on Mathlib's DividedPowers. No sorry; axioms propext, Classical.choice, Quot.sound. Part of the constructivist (commutative-ring) programme for the mass work.",
    },
  ],
});
