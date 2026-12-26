import QOU.Transcendental.Observations.DipoleWeakResolvent.MomentBounded

/-!
# DipoleWeakResolvent: `tendsto_bdd_mul`

One archimedean statement of `QOU.Transcendental.Observations.DipoleWeakResolvent`.

Archimedean step: T2 tendsto_bdd_mul
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleWeakResolvent

open MeasureTheory Set Polynomial Filter Topology
open QOU.Observations.CoulombDipoleResolvent
open QOU.Transcendental.Observations.CoulombFormDomain

theorem tendsto_bdd_mul {q c : ℝ} (hq : 0 < q) {g : ℝ → ℝ} (hg : ∀ r, 0 ≤ r → |g r| ≤ c)
    (Q : ℝ[X]) : Tendsto (fun r => g r * expPoly q Q r) atTop (𝓝 0) := by
  have h := (expPoly_tendsto hq Q).abs.const_mul c
  rw [abs_zero, mul_zero] at h
  refine squeeze_zero_norm' ?_ h
  filter_upwards [eventually_ge_atTop 0] with r hr
  rw [Real.norm_eq_abs, abs_mul]
  exact mul_le_mul_of_nonneg_right (hg r hr) (abs_nonneg _)

end QOU.Transcendental.Observations.DipoleWeakResolvent
