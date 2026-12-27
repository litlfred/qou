import QOU.Transcendental.BringsSurface.CartanJet.CurveVelocity
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The integral of a jet differential along a path on a curve

The jet differential `f⁽ⁿ⁺¹⁾ dz` is the differential of `f⁽ⁿ⁾`, so its integral along a path is the
difference of the values of `f⁽ⁿ⁾` at the two ends.

Archimedean step: T3 integral_jet

## References
- [leitner2026] brings-surface/sw-classical-jet-exactness
-/

set_option autoImplicit false

open Set KaehlerDifferential

namespace QOU.Transcendental.BringsSurface

/-- **Integral of a jet differential.** `φ` is a path of points of the curve, `z'` the velocity of
its coordinate `z`, and `δ = d/dz`. -/
-- Ref: [leitner2026] brings-surface/sw-classical-jet-exactness
theorem integral_jet {B : Type*} [CommRing B] [Algebra ℂ B] {z : B}
    (hz : Submodule.span B {D ℂ B z} = ⊤) (δ : Derivation ℂ B B) (hδ : δ z = 1)
    (φ : ℝ → B →ₐ[ℂ] ℂ) (hφ : ∀ f, DifferentiableOn ℝ (fun r => φ r f) (Icc 0 1)) {z' : ℝ → ℂ}
    (hz' : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (fun r => φ r z) (z' t) (Icc 0 1) t)
    (hc : ContinuousOn z' (Icc 0 1)) (f : B) (n : ℕ) :
    ∫ t in (0 : ℝ)..1, φ t (δ^[n + 1] f) * z' t = φ 1 (δ^[n] f) - φ 0 (δ^[n] f) := by
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le zero_le_one
    (hφ _).continuousOn (fun t ht => ?_) ?_
  · rw [Function.iterate_succ_apply']
    exact (hasDerivWithinAt_point hz δ hδ φ (uniqueDiffOn_Icc_zero_one t (Ioo_subset_Icc_self ht))
      (fun g => hφ g t (Ioo_subset_Icc_self ht)) (hz' t (Ioo_subset_Icc_self ht)) _).hasDerivAt
      (Icc_mem_nhds ht.1 ht.2)
  · refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le zero_le_one]
    exact (hφ _).continuousOn.mul hc

end QOU.Transcendental.BringsSurface
