import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qbeta-delta-tau-surrogate-taylor-coefficients",
  title: "Proof of the Taylor coefficients of the surrogate $\\Delta\\mathrm{tr}_M$",
  uses: [
    "prop:qbeta-delta-tau-surrogate-taylor-coefficients",
    "prop:qbeta-per-block-chi-closed-forms",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "All sixteen coefficients (both frames, orders 0-7) re-checked by exact rational power-series division " +
        "on 2026-12-07. Lean: `delta_tau_M_surrogate_taylor_witness` and the order-2 file " +
        "`QBetaDeltaTauSurrogateOrder2.lean` (sorry-free). The catalogue concerns the stated rational function; " +
        "that it is the trace difference of the nucleon words rests on the unproved per-block closed forms.",
    },
  ],
});
