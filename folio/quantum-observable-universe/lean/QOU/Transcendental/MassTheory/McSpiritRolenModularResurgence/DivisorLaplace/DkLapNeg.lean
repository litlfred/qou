import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.ContinuousDk

/-!
# Divisor sums of a Laplace integral: `dkLap_neg`

A step of `DivisorLaplace`.

Archimedean step: T2 dkLap_neg
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

/-- The Laplace integral of `2x / (1 - x²)` along the ray through `e`. -/
noncomputable def dkLap (e X : ℂ) : ℂ := ∫ t in Ioi (0 : ℝ), exp (-(X * e * t)) * dk 1 (t * e) * e

theorem dkLap_neg (e X : ℂ) : dkLap (-e) (-X) = dkLap e X := by
  unfold dkLap
  refine integral_congr_ae (.of_forall fun t => ?_)
  simp only
  rw [show (t : ℂ) * -e = -(t * e) by ring, neg_mul_neg]; unfold dk; rw [neg_neg]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
