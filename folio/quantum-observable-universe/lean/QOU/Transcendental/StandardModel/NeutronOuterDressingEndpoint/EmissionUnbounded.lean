import QOU.Transcendental.StandardModel.NeutronOuterRadiativeCorrection
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# Photon emission alone has no finite total

Bean `qou-lpih`; overview in `NeutronOuterDressingEndpoint.lean`. No measured value enters.

Archimedean step: T3 emission_unbounded

-- Ref: [leitner2026] docs/audits/2026-12-23-neutron-beta-corrections.md
-/

namespace QOU.StandardModel.NeutronOuterDressingEndpoint

open QOU.StandardModel.NeutronOuterRadiativeCorrection Filter Topology Set

/-- **Emission alone is unbounded.** With coefficient `A > 0` and photon energies between a cutoff
`l` and `Δ`, the emission probability `A·∫ dω/ω` exceeds every bound as `l → 0`. -/
theorem emission_unbounded {A Δ : ℝ} (hA : 0 < A) (hΔ : 0 < Δ) :
    Tendsto (fun l => A * ∫ ω in l..Δ, ω⁻¹) (𝓝[>] 0) atTop := by
  have h : Tendsto (fun l => A * (Real.log Δ - Real.log l)) (𝓝[>] 0) atTop :=
    (tendsto_atTop_add_const_left _ (Real.log Δ)
      (tendsto_neg_atBot_atTop.comp Real.tendsto_log_nhdsGT_zero)).const_mul_atTop hA
  refine h.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with l hl
  have hl0 : (0 : ℝ) < l := hl
  rw [integral_inv_of_pos hl0 hΔ, Real.log_div hΔ.ne' hl0.ne']

end QOU.StandardModel.NeutronOuterDressingEndpoint
