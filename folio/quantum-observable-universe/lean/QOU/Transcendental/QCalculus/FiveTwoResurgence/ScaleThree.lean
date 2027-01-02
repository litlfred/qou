import Mathlib.Analysis.Complex.Basic

/-!
# A linear relation with three terms

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 scale_three
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

/-- If `a x = y₁ + y₂ + y₃` with `|a| ≥ 3/4`, then a bound for the three terms gives one for `x`. -/
theorem scale_three {t : ℝ} (ht : 0 < t) {a x y₁ y₂ y₃ : ℂ} {E B : ℝ} (hE : 0 ≤ E) (ha : 3 / 4 ≤ ‖a‖) (e : a * x = y₁ + y₂ + y₃)
    (hB : t ^ 10 * (‖y₁‖ * E) + t ^ 10 * (‖y₂‖ * E) + t ^ 10 * (‖y₃‖ * E) ≤ B) : t ^ 10 * (‖x‖ * E) ≤ 4 / 3 * B := by
  have T : 0 < t ^ 10 := by positivity
  have k := congrArg norm e
  rw [norm_mul] at k
  have k2 := norm_add₃_le (a := y₁) (b := y₂) (c := y₃)
  have k3 : 3 / 4 * ‖x‖ ≤ ‖y₁‖ + ‖y₂‖ + ‖y₃‖ := le_trans (by gcongr) (k.le.trans k2)
  have k4 := mul_le_mul_of_nonneg_left k3 (mul_nonneg T.le hE)
  linarith

end QOU.QCalculus.FiveTwoResurgence
