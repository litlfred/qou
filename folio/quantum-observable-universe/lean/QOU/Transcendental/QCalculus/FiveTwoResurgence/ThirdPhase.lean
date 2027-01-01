import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The exponentials in the jumps of the third function

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_phase
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

/-- The exponentials in the jumps of the third function on `iℝ₊`, with `x = e^{−2π/t}`. -/
theorem third_phase {t : ℝ} (t0 : 0 < t) (w s : ℂ) {x : ℂ} (hx : x = (Real.exp (-(2 * Real.pi / t)) : ℂ)) :
    exp (I * (w - I * s) * (t : ℂ)⁻¹) * exp (w / (t * I)) = exp (I * s / (t * I)) ∧
    exp (I * (-w - I * s) * (t : ℂ)⁻¹) * exp (w / (-(t * I))) = exp (I * s / (t * I)) ∧
    exp (I * (w + I * s + 2 * Real.pi * I) * (t : ℂ)⁻¹) * exp (w / (t * I)) = x * exp (-(I * s) / (t * I)) ∧
    exp (I * (-w + I * s + 2 * Real.pi * I) * (t : ℂ)⁻¹) * exp (w / (-(t * I))) = x * exp (-(I * s) / (t * I)) := by
  have xe : ∀ w₁ w₂ : ℂ, w₁ - w₂ = I * (2 * Real.pi * I) * (t : ℂ)⁻¹ → exp w₁ = x * exp w₂ := fun w₁ w₂ h => by
    rw [hx, ofReal_exp, ← exp_add]; congr 1; push_cast
    rw [div_eq_mul_inv]; linear_combination h + 2 * Real.pi * (t : ℂ)⁻¹ * I_sq
  have i1 : ∀ w : ℂ, w / (t * I) = -(I * w * (t : ℂ)⁻¹) := fun w => by
    rw [div_eq_mul_inv, mul_inv, inv_I]; ring
  have i2 : ∀ w : ℂ, w / (-(t * I)) = I * w * (t : ℂ)⁻¹ := fun w => by rw [div_neg, i1, neg_neg]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← exp_add, i1, i1]; congr 1; ring
  · rw [← exp_add, i1, i2]; congr 1; ring
  · rw [← exp_add]; refine xe _ _ ?_
    rw [i1, i1]; ring
  · rw [← exp_add]; refine xe _ _ ?_
    rw [i1, i2]; ring

end QOU.QCalculus.FiveTwoResurgence
