import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spectral-loop-current-scale-bridge",
  of: "prop:spectral-loop-current-scale-bridge",
  title: "Proof of the spectral loop-current and cubic-pole summation proposition",
  uses: [
    "prop:spectral-loop-current-scale-bridge",
    "prop:electrical-collision-rewrite-bridge",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.MTower.SpectralLoopCurrent.cubic_casimir_generating_series",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `QOU/MassTheory/MTower/SpectralLoopCurrentBridge.lean`: Item 1 (`flux_twisted_resolvent_deriv_eq_current`, `trace_resolvent_current_sq`), Item 2 (`activated_spectral_q_average`), Item 3 (`cubic_casimir_generating_series`, `spectralMultiplierM1_mono`, `spectral_pole_enhances_k1_by_inv_hbar_cubed`), Item 4 (`spectral_current_rerouting_binding`).",
    },
  ],
});
