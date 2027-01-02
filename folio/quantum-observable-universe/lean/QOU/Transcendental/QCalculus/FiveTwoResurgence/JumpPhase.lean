import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The exponentials in the jumps

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 jump_phase
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

/-- The exponentials in the jumps on `iℝ₊`, with `x = e^{−2π/t}`. -/
theorem jump_phase {t : ℝ} (t0 : 0 < t) (e₀ : ℂ) (s : ℂ) {x : ℂ} (hx : x = (Real.exp (-(2 * Real.pi / t)) : ℂ)) :
    exp (I * (2 * Real.pi * I) * (t : ℂ)⁻¹) = x ∧
    exp (I * (-e₀ - I * s) * (t : ℂ)⁻¹) * exp (I * s / (-(t * I))) = exp (e₀ / (t * I)) ∧
    exp (I * ((-(2 * e₀.re) : ℝ) + 2 * Real.pi * I) * (t : ℂ)⁻¹) * exp ((starRingEnd ℂ) e₀ / (-(t * I))) = x * exp (e₀ / (t * I)) ∧
    exp (I * (-(starRingEnd ℂ) e₀ + I * s + 2 * Real.pi * I) * (t : ℂ)⁻¹) * exp (-(I * s) / (-(t * I))) =
      x * exp ((starRingEnd ℂ) e₀ / (t * I)) ∧
    exp (I * ((-(2 * e₀.re) : ℝ) + 2 * Real.pi * I) * (t : ℂ)⁻¹) * exp (e₀ / (-(t * I))) =
      x * exp ((starRingEnd ℂ) e₀ / (t * I)) ∧
    (starRingEnd ℂ) (exp (e₀ / (-(t * I)))) = exp ((starRingEnd ℂ) e₀ / (t * I)) := by
  have xe : ∀ w₁ w₂ : ℂ, w₁ - w₂ = I * (2 * Real.pi * I) * (t : ℂ)⁻¹ → exp w₁ = x * exp w₂ := fun w₁ w₂ h => by
    rw [hx, ofReal_exp, ← exp_add]; congr 1; push_cast
    rw [div_eq_mul_inv]; linear_combination h + 2 * Real.pi * (t : ℂ)⁻¹ * I_sq
  have i1 : ∀ w : ℂ, w / (t * I) = -(I * w * (t : ℂ)⁻¹) := fun w => by
    rw [div_eq_mul_inv, mul_inv, inv_I]; ring
  have i2 : ∀ w : ℂ, w / (-(t * I)) = I * w * (t : ℂ)⁻¹ := fun w => by rw [div_neg, i1, neg_neg]
  have two : 2 * ((e₀.re : ℝ) : ℂ) = e₀ + (starRingEnd ℂ) e₀ := by rw [add_conj]; push_cast; ring
  refine ⟨by rw [xe _ 0 (by ring), exp_zero, mul_one], ?_, ?_, ?_, ?_, ?_⟩
  · rw [← exp_add, i1, i2]; congr 1; ring
  · rw [← exp_add]; refine xe _ _ ?_
    rw [i1, i2]; push_cast; linear_combination -(I * (t : ℂ)⁻¹) * two
  · rw [← exp_add]; refine xe _ _ ?_
    rw [i1, i2]; ring
  · rw [← exp_add]; refine xe _ _ ?_
    rw [i1, i2]; push_cast; linear_combination -(I * (t : ℂ)⁻¹) * two
  · rw [← exp_conj, map_div₀, map_neg, map_mul, conj_ofReal, conj_I, mul_neg, neg_neg]

end QOU.QCalculus.FiveTwoResurgence
