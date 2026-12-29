import QOU.Transcendental.QCalculus.FiveTwoResurgence.Defs
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The square root of the normalising factor

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 half_rules
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- The factor `half` is analytic, `half² = nrm³`, it commutes with complex conjugation up to inversion, and it changes sign
together with the Gaussian factor of the connection formula. -/
theorem half_rules {b : ℂ} (b0 : b ≠ 0) : AnalyticAt ℂ half b ∧ half b * half b = nrm b ^ 3 ∧
    half ((starRingEnd ℂ) b) * (starRingEnd ℂ) (half b) = 1 ∧
    half (-(I * b)) * exp (2 * Real.pi * I * (-((b - b⁻¹) ^ 2 / 4))) = -half b := by
  have i2 : (I * b)⁻¹ = -(I * b⁻¹) := by rw [mul_inv, inv_I]; ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · have a : AnalyticAt ℂ (fun b : ℂ => b⁻¹) b := analyticAt_inv b0
    unfold half
    exact ((analyticAt_const.mul (((analyticAt_id.pow 2).add (a.pow 2)).add analyticAt_const |>.div analyticAt_const
      (by norm_num))).neg).cexp
  · rw [half, nrm, ← exp_add, ← exp_nat_mul]; congr 1; push_cast; ring
  · rw [half, half, ← exp_conj, ← exp_add, ← exp_zero]
    congr 1
    simp only [map_neg, map_mul, map_div₀, map_add, map_pow, map_inv₀, conj_ofReal, conj_I, map_ofNat]
    ring
  · rw [half, half, ← exp_add, neg_eq_neg_one_mul (exp _), ← exp_pi_mul_I, ← exp_add]
    congr 1
    rw [inv_neg, i2]
    have k : b * b⁻¹ = 1 := mul_inv_cancel₀ b0
    linear_combination (-(Real.pi * I / 4) * (b ^ 2 + b⁻¹ ^ 2)) * I_sq + Real.pi * I * k

end QOU.QCalculus.FiveTwoResurgence
