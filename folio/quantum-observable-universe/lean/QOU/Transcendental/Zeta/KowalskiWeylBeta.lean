import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Frobenius roots on the circle of radius `√q`

Archimedean step: T2 `beta_eq_exp` (`αⱼ = √q e^{iθⱼ}` gives `αⱼ²/q = e^{2iθⱼ}`).

This is the normalisation behind `QOU.Transcendental.Zeta.KowalskiWeylAngles`: the algebraic
quantity `βⱼ = αⱼ² q⁻¹` of `QOU.Core.KowalskiWeylIndependence` is the point `e^{2iθⱼ}` on the
unit circle when the Frobenius root is written `αⱼ = √q e^{iθⱼ}` (Weil's bound `|αⱼ| = √q`).

Sorry-free. No measured value enters.
-/

namespace QOU.Transcendental.Zeta.KowalskiWeylAngles

open Complex

/-- `αⱼ = √q e^{iθⱼ}` gives `αⱼ² / q = e^{2iθⱼ}`. -/
theorem beta_eq_exp (q : ℝ) (hq : 0 < q) (θ : ℝ) :
    ((Real.sqrt q : ℂ) * Complex.exp (θ * I)) ^ 2 / (q : ℂ) = Complex.exp ((2 * θ : ℝ) * I) := by
  have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast hq.ne'
  have hs : ((Real.sqrt q : ℂ)) ^ 2 = q := by
    rw [← ofReal_pow, Real.sq_sqrt hq.le]
  rw [mul_pow, hs, ← Complex.exp_nat_mul, mul_div_cancel_left₀ _ hq']
  congr 1; push_cast; ring

end QOU.Transcendental.Zeta.KowalskiWeylAngles
