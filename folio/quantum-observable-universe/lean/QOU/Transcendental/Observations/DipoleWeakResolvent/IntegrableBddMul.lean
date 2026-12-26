import QOU.Transcendental.Observations.DipoleWeakResolvent.TendstoBddMul

/-!
# DipoleWeakResolvent: `integrable_bdd_mul`

One archimedean statement of `QOU.Transcendental.Observations.DipoleWeakResolvent`.

Archimedean step: T2 integrable_bdd_mul
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleWeakResolvent

open MeasureTheory Set Polynomial Filter Topology
open QOU.Observations.CoulombDipoleResolvent
open QOU.Transcendental.Observations.CoulombFormDomain

theorem integrable_bdd_mul {q c : ℝ} (hq : 0 < q) {g : ℝ → ℝ} (hc : Continuous g)
    (hg : ∀ r, 0 ≤ r → |g r| ≤ c) (Q : ℝ[X]) :
    IntegrableOn (fun r => g r * expPoly q Q r) (Ioi 0) := by
  refine ((expPoly_integrable hq Q).norm.const_mul c).mono'
    (hc.mul (expPoly_continuous q Q)).aestronglyMeasurable ?_
  filter_upwards [self_mem_ae_restrict measurableSet_Ioi] with r hr
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_right (hg r (le_of_lt hr)) (norm_nonneg _)

end QOU.Transcendental.Observations.DipoleWeakResolvent
