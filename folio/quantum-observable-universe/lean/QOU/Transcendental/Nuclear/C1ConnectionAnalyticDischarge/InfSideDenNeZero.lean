import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.ZeroSideIndicialRootStructure

/-!
# `C1ConnectionAnalyticDischarge`, step 12 of 33: `infSideDen_ne_zero`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 infSideDen_ne_zero
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- **`∞`-side non-resonance:** when `1 < ‖p‖` and `T² p³ = p² - 1`, `infSideDen p T k ≠ 0` for
every `k ≥ 1`. -/
theorem infSideDen_ne_zero {p T : ℂ} (hp : 1 < ‖p‖) (hT : T ^ 2 * p ^ 3 = p ^ 2 - 1)
    {k : ℕ} (hk : 1 ≤ k) : infSideDen p T k ≠ 0 := by
  have hp2_ne : p ^ 2 - 1 ≠ 0 := by
    intro h0
    have h1 : ‖p ^ 2‖ = 1 := by rw [sub_eq_zero.mp h0, norm_one]
    rw [norm_pow] at h1
    nlinarith
  have hfac : infSideDen p T k = (p ^ 2 - 1) * ((p⁻¹) ^ (2 * k) - 1) := by
    unfold infSideDen
    rw [Ring.inverse_eq_inv']
    linear_combination hT * (p⁻¹) ^ (2 * k)
  rw [hfac]
  refine mul_ne_zero hp2_ne (sub_ne_zero.mpr fun h1 => ?_)
  have hn : ‖(p⁻¹) ^ (2 * k)‖ = 1 := by rw [h1, norm_one]
  rw [norm_pow, norm_inv] at hn
  have hi0 : 0 < ‖p‖⁻¹ := by have : 0 < ‖p‖ := lt_trans zero_lt_one hp; positivity
  have hi1 : ‖p‖⁻¹ < 1 := inv_lt_one_of_one_lt₀ hp
  have hlt : (‖p‖⁻¹) ^ (2 * k) < 1 := pow_lt_one₀ hi0.le hi1 (by omega)
  linarith

end QOU.QBeta.C1Analytic
