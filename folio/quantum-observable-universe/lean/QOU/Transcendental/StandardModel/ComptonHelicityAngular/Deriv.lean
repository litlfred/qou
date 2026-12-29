/-
  The angular integral of the polarised Compton difference, one step: the antiderivative
  in c = cos θ. Part of the chain under
  `QOU.Transcendental.StandardModel.ComptonHelicityAngular`; the root module states the
  result and its sources.

  Archimedean step: T3 hasDerivAt_G
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

open Real

namespace QOU.Transcendental.StandardModel.ComptonHelicityAngular

/-- The κ₀-linear helicity-difference integrand at lab photon energy `x` and `c = cos θ`
(units e = 1, α = 1/(4π): `Δσ₁ = (1/(8π)) ∫_{-1}^{1} f dc`, see the root module). -/
noncomputable def f (x c : ℝ) : ℝ :=
  x * (1 - c) * (2 * c ^ 2 * x - 2 * c * x - 3 * c + 1) / (1 + x * (1 - c)) ^ 3

/-- The variable `y = 1 + x(1 − c) = ω/ω'`. -/
noncomputable def y (x c : ℝ) : ℝ := 1 + x * (1 - c)

/-- An antiderivative of `f x` in `c`. -/
noncomputable def G (x c : ℝ) : ℝ :=
  2 / (x * y x c) - 2 * y x c / x ^ 2 + (2 * x + 3) / x ^ 2 * log (y x c)
    + 1 / (2 * x ^ 2 * y x c ^ 2)

theorem hasDerivAt_G {x c : ℝ} (hx : 0 < x) (hy : 0 < y x c) :
    HasDerivAt (G x) (f x c) c := by
  have hY : HasDerivAt (fun t => y x t) (-x) c := by
    have := ((hasDerivAt_id c).const_sub 1).const_mul x |>.const_add 1
    unfold y; convert this using 1 <;> first | rfl | ring | (funext t; simp only [Pi.add_apply, Pi.sub_apply, id]) |
      (funext t; simp only [Pi.add_apply, Pi.sub_apply, id]; ring)
  have hy0 : y x c ≠ 0 := hy.ne'
  have hx0 : x ≠ 0 := hx.ne'
  have h1 := (hY.const_mul x).inv (mul_ne_zero hx0 hy0)
  have h2 := hY.const_mul (2 / x ^ 2)
  have h3 := (hY.log hy0).const_mul ((2 * x + 3) / x ^ 2)
  have h4 := ((hY.pow 2).const_mul (2 * x ^ 2)).inv (by simp only [Pi.pow_apply]; positivity)
  have := ((h1.const_mul 2).sub h2).add h3 |>.add h4
  unfold G
  convert this using 1
  · funext t; simp only [Pi.add_apply, Pi.sub_apply, Pi.inv_apply, Pi.pow_apply, div_eq_mul_inv, mul_inv]; ring
  · unfold f; rw [show (1 + x * (1 - c)) = y x c from rfl]
    simp only [Pi.pow_apply]
    field_simp
    unfold y
    ring

end QOU.Transcendental.StandardModel.ComptonHelicityAngular
