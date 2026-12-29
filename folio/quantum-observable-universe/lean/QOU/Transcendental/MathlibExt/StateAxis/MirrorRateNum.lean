import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Rational bounds for the rate of the mirror image

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 mirror_rate_num
-/

set_option autoImplicit false

namespace Complex.StateAxis


/-- The last step of `mirror_rate`, with real numbers. -/
theorem mirror_rate_num {L Z a : ℝ} (d : L ≤ 0.971) (dl : -0.971 ≤ L) (s1 : 0.425 ≤ Z) (s2 : Z ≤ 0.49)
    (u : 3 / (2 * Real.pi) * L - 1 * Real.pi / 4 * (Z - 1) + Real.pi * 0 * 0 = a + (1 * Real.pi / 4 + Real.pi * 0 - Real.pi / 8)) :
    -2 ≤ a - Real.pi / 8 ∧ a - Real.pi / 8 ≤ 0.15 := by
  have pi := Real.pi_pos
  have pi1 := Real.pi_gt_d2
  have pi2 := Real.pi_lt_d2
  have f : 3 / (2 * Real.pi) * L ≤ 0.4642 := by
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; nlinarith
  have f' : -0.4643 ≤ 3 / (2 * Real.pi) * L := by
    rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]; nlinarith
  have q1 : 3.14 * 0.425 ≤ Real.pi * Z := by gcongr
  have q2 : Real.pi * Z ≤ 3.15 * 0.49 := by gcongr
  constructor <;> linarith

end Complex.StateAxis
