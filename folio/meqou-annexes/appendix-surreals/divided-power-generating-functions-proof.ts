import { proof } from "../../schema/builders";

export default proof({
  label: "prf:divided-power-generating-functions",
  of: "thm:divided-power-generating-functions",
  title: "Proof of the divided-power generating-function identities",
  lean: { ref: "qou:MathlibExt.DividedPowerSeries.generating_functions_every_item" },
  uses: ["thm:divided-power-generating-functions", "thm:divided-power-exp-log"],
  cites: ["berthelot1974"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Formalised in `MathlibExt/RingTheory/DividedPowers/ExpLog.lean` (theorems `dpSeries_mul`, `derivative_dpSeries`, `dpSeries_eq_egf`, `moment_cumulant_ode`, `involution_ode`, `todd_mul_oneSubExpNeg`)." },
  ],
});
