import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The angle of the critical point

Archimedean step: T3 crit_angle
-/

set_option autoImplicit false

namespace Complex.StateHeight

/-- Bounds for the angle `πx` of a number with real part `p/2 − 1` and size `r`, `r² = p² − p`. -/
theorem crit_angle {p r x : ℝ} (p1 : 1.32 < p) (p2 : p < 1.33) (E0 : 0 < r) (nE : r ^ 2 = p ^ 2 - p) (r1 : -1 < x) (r2 : x < 0)
    (cE : p / 2 - 1 = r * Real.cos (Real.pi * x)) : -(7 / 10) < x ∧ x < -(2 / 3) := by
  have pi := Real.pi_pos
  have cneg : Real.cos (Real.pi * x) = Real.cos (-(Real.pi * x)) := (Real.cos_neg _).symm
  have lo : -(7 / 10) < x := by
    by_contra h
    have c1 : Real.cos (-(Real.pi * x)) ≤ Real.cos (Real.pi / 5 + Real.pi / 2) :=
      Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (by nlinarith) (by nlinarith)
    rw [Real.cos_add_pi_div_two, ← cneg] at c1
    have s5 : 0 < Real.sin (Real.pi / 5) := Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
    have sq := Real.sin_sq_add_cos_sq (Real.pi / 5)
    rw [Real.cos_pi_div_five] at sq
    have r5 : √5 ≤ 2.24 := Real.sqrt_le_iff.2 ⟨by norm_num, by norm_num⟩
    have r5' : √5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
    have k : r * Real.sin (Real.pi / 5) ≤ 1 - p / 2 := by
      have := mul_le_mul_of_nonneg_left c1 E0.le
      linarith
    have k2 : (r * Real.sin (Real.pi / 5)) ^ 2 ≤ (1 - p / 2) ^ 2 := by gcongr
    rw [mul_pow, nE] at k2
    have s6 : 0.34 ≤ Real.sin (Real.pi / 5) ^ 2 := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left s6 (show 0 ≤ p ^ 2 - p by nlinarith)]
  have hi : x < -(2 / 3) := by
    by_contra h
    have c1 : Real.cos (Real.pi - Real.pi / 3) ≤ Real.cos (-(Real.pi * x)) :=
      Real.cos_le_cos_of_nonneg_of_le_pi (by nlinarith) (by linarith) (by nlinarith)
    rw [Real.cos_pi_sub, Real.cos_pi_div_three, ← cneg] at c1
    have k : 2 * (1 - p / 2) ≤ r := by
      have := mul_le_mul_of_nonneg_left c1 E0.le
      linarith
    have k2 : (2 * (1 - p / 2)) ^ 2 ≤ r ^ 2 := by gcongr; linarith
    rw [nE] at k2
    nlinarith
  exact ⟨lo, hi⟩

end Complex.StateHeight
