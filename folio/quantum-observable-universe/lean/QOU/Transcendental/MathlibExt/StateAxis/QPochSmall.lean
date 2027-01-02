import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularLines.QPochNear
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# The infinite product near 1

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 qPoch_small
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open MathlibExt.QPochhammerTheta QOU.QCalculus.GaroufalidisWheelerTheoremOneFour in
/-- `(u;q)_∞` is at most `e²` for `|u| ≤ 1`, and at least `1/2` for `|u| ≤ 1/6`, if `|q| ≤ 1/2`. -/
theorem qPoch_small {u q : ℂ} (hq : ‖q‖ ≤ 1 / 2) :
    (‖u‖ ≤ 1 → ‖qPochInf u q‖ ≤ Real.exp 2) ∧ (‖u‖ ≤ 1 / 6 → 1 / 2 ≤ ‖qPochInf u q‖) := by
  have n := qPoch_near (x := u) (q := q) (by linarith)
  have i : (1 - ‖q‖)⁻¹ ≤ 2 := by
    rw [inv_le_comm₀ (by linarith) two_pos]; linarith
  have u0 := norm_nonneg u
  refine ⟨fun hu => ?_, fun hu => ?_⟩
  · have a : ‖u‖ * (1 - ‖q‖)⁻¹ ≤ 2 := by nlinarith [inv_nonneg.2 (show 0 ≤ 1 - ‖q‖ by linarith)]
    have b := norm_sub_norm_le (qPochInf u q) 1
    rw [norm_one] at b
    have := Real.exp_le_exp.2 a
    linarith
  · have a : ‖u‖ * (1 - ‖q‖)⁻¹ ≤ 1 / 3 := by nlinarith [inv_nonneg.2 (show 0 ≤ 1 - ‖q‖ by linarith)]
    have b := norm_sub_norm_le 1 (qPochInf u q)
    rw [norm_one, norm_sub_rev] at b
    have e : Real.exp (1 / 3) ≤ 3 / 2 := by
      have h : Real.exp (1 / 3) ^ 3 ≤ (3 / 2 : ℝ) ^ 3 := by
        rw [← Real.exp_nat_mul]; norm_num; linarith [Real.exp_one_lt_d9]
      exact le_of_pow_le_pow_left₀ (by norm_num) (by norm_num) h
    have := (Real.exp_le_exp.2 a).trans e
    linarith

end Complex.StateAxis
