import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The imaginary part of the critical point

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 crit_im
-/

set_option autoImplicit false

namespace Complex.StateAxis



/-- The imaginary part of the critical point lies between `0.1285` and `0.1372`. -/
theorem crit_im {p y : ℝ} (p1 : 1.32 < p) (p2 : p < 1.33) (hy : y = 3 / (2 * Real.pi) * Real.log p) :
    0.1285 < y ∧ y < 0.1372 := by
  have pi := Real.pi_pos
  have l1 : 0.27 ≤ Real.log p := by
    rw [Real.le_log_iff_exp_le (by linarith)]
    have a : Real.exp (-0.045) ≥ 0.955 := by have := Real.add_one_le_exp (-0.045 : ℝ); linarith
    have b : Real.exp 0.27 * Real.exp (-0.045) ^ 6 = 1 := by
      rw [← Real.exp_nat_mul, ← Real.exp_add]; norm_num
    have c : (0.955 : ℝ) ^ 6 ≤ Real.exp (-0.045) ^ 6 := by gcongr
    have := mul_le_mul_of_nonneg_left c (Real.exp_pos 0.27).le
    rw [b] at this
    norm_num at this ⊢
    linarith
  have l2 : Real.log p ≤ 0.287 := by
    rw [Real.log_le_iff_le_exp (by linarith)]
    have := Real.sum_le_exp_of_nonneg (x := 0.287) (by norm_num) 4
    norm_num [Finset.sum_range_succ, Nat.factorial] at this ⊢
    linarith
  rw [hy, div_mul_eq_mul_div]
  constructor
  · rw [lt_div_iff₀ (by positivity)]; nlinarith [Real.pi_lt_d2]
  · rw [div_lt_iff₀ (by positivity)]; nlinarith [Real.pi_gt_d2]

end Complex.StateAxis
