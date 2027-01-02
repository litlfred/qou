import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import Mathlib.Analysis.Complex.Basic

/-!
# Crude bound for the constant in the second series

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 crude_shift
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev

/-- The constant in the second series is at most `260 Y⁴`. -/
theorem crude_shift {a : ℕ} (ha2 : a ≤ 2) {Y : ℝ} (Y1 : 1 ≤ Y) {q σ : ℂ} (s0 : ‖σ‖ ≤ 14 * Y ^ 2)
    (L2 : ‖lamTwoInf q‖ ≤ (2 * Y) ^ 3) :
    ‖σ ^ 2 - 3 * lamTwoInf q - a / 12 * (1 - 24 * lamTwoInf q)‖ ≤ 260 * Y ^ 4 := by
  generalize lamTwoInf q = l at *
  have a2 : (a : ℝ) ≤ 2 := by exact_mod_cast ha2
  have e : (2 * Y) ^ 3 = 8 * Y ^ 3 := by ring
  rw [e] at L2
  have h1 : ‖1 - 24 * l‖ ≤ 1 + 24 * (8 * Y ^ 3) := by
    refine (norm_sub_le _ _).trans ?_
    rw [norm_one, norm_mul, Complex.norm_ofNat]; linarith
  have h2 : ‖σ ^ 2‖ ≤ 196 * Y ^ 4 := by
    rw [norm_pow]; exact (pow_le_pow_left₀ (norm_nonneg _) s0 2).trans (le_of_eq (by ring))
  have h3 : ‖(a / 12 * (1 - 24 * l) : ℂ)‖ ≤ 2 / 12 * (1 + 24 * (8 * Y ^ 3)) := by
    rw [norm_mul, norm_div, Complex.norm_natCast, Complex.norm_ofNat]
    exact mul_le_mul (by linarith) h1 (norm_nonneg _) (by norm_num)
  have h4 : ‖3 * l‖ ≤ 24 * Y ^ 3 := by rw [norm_mul, Complex.norm_ofNat]; linarith
  have y3 : Y ^ 3 ≤ Y ^ 4 := pow_le_pow_right₀ Y1 (by norm_num)
  have y4 : 1 ≤ Y ^ 4 := one_le_pow₀ Y1
  have h5 := norm_sub_le (σ ^ 2 - 3 * l) (a / 12 * (1 - 24 * l))
  have h6 := norm_sub_le (σ ^ 2) (3 * l)
  linarith

end QOU.QCalculus.FiveTwoResurgence
