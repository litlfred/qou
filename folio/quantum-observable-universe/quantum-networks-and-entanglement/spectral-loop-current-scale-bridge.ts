import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spectral-loop-current-scale-bridge",
  lean: { ref: "qou:QOU.QuantumNetworks.spectral_loop_current_scale_bridge" },
  title: "Byers--Yang holonomy current, activated cubic spectral-pole summation, and Rayleigh rerouting ratios",
  uses: [
    "def:electrical-network",
    "prop:kron-reduction",
    "prop:electrical-collision-rewrite-bridge",
  ],
  cites: ["weyl1923", "lyons-peres2016", "dorfler-bullo2013"],
  proofs: ["prf:spectral-loop-current-scale-bridge"],
  tags: [
    "electrical-network",
    "loop-current",
    "spectral-resolvent",
    "activated-eigenvalues",
    "byers-yang",
    "current-rerouting",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): with no Lean" },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over generic `[CommRing R]`, `[Field K]`, and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` `ℝ`/`ℂ` imports, `0 [Coev]`): `QOU/MassTheory/MTower/SpectralLoopCurrentBridge.lean` (`flux_twisted_resolvent_deriv_eq_current`, `trace_resolvent_current_sq`, `activated_spectral_q_average`, `cubic_casimir_generating_series`, `spectralMultiplierM1_mono`, `spectral_pole_enhances_k1_by_inv_hbar_cubed`, `spectral_current_rerouting_binding`) and sibling `spectral-loop-current-scale-bridge.lean` (`QOU.QuantumNetworks.spectral_loop_current_scale_bridge`). Diagnostic forward evaluation at the proton-pinned substrate value `q₀ = 1.10997864…` (`ħ_q = 1 - q₀⁻¹ = 0.09908176…`, zero fitting): the linear spectral weight `x = q₀⁻¹` yields `ℳ₁(q₀⁻¹) = (1 + q₀⁻¹)/ħ_q³ ≈ 1954.27` and `q₀ ℳ₁(q₀⁻¹) = (1 + q₀)/ħ_q³ ≈ 2169.20` (within `0.78%` of the unscaled `k = 1` pairwise resistance-drop ratio `2.22457 / 0.0010335 ≈ 2152.5`), whereas the quadratic spectral weight `x = q₀⁻²` yields `ℳ₁(q₀⁻²) = (1 + q₀⁻²)/(1 - q₀⁻²)³ ≈ 271.18` (`7.21×` smaller; exact ratio `(1 + q⁻¹)⁴/(1 + q⁻²) → 8` as `q → 1`). Which spectral measure (`x = q⁻¹` vs `x = q⁻²`, and the prefactor `I₀²` from `(𝐂, A, τ)`) governs the physical nucleon loop current remains open.",
    },
  ],
});
