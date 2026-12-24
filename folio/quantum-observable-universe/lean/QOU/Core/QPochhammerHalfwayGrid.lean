import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A geometric grid that straddles `1` at half a step

Bean `qou-icx5`. If `q = r²` and `x r^(2K+1) = 1`, then every `x qᵏ` is an odd power of `r`,
so no point of the grid is close to `1`: the distance is at least `(q - 1)/4` for `r ≤ 3/2`.
Over any ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.QPochhammer.HalfwayGrid

/-- The grid `x (r²)ᵏ` keeps distance `(r² - 1)/4` from `1`. -/
theorem sub_one_le_four_mul_abs {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {x r : F} {K : ℕ} (hx0 : 0 < x) (hr1 : 1 < r) (hr2 : 2 * r ≤ 3)
    (hxr : x * r ^ (2 * K + 1) = 1) (k : ℕ) :
    r * r - 1 ≤ 4 * |1 - x * (r * r) ^ k| := by
  have hr0 : 0 < r := by linarith
  have hq1 : 1 < r * r := by nlinarith
  have hpow : (r * r) ^ k = r ^ (2 * k) := by rw [← sq, ← pow_mul]
  have hgap : (r * r - 1) * r ≤ 4 * (r - 1) := by nlinarith [mul_pos hr0 hr0]
  rw [hpow]
  rcases le_or_gt k K with hk | hk
  · -- below the crossing: `x r^(2k) · r ≤ 1`
    have h3 : x * r ^ (2 * k) * r ≤ 1 := by
      rw [mul_assoc, ← pow_succ, ← hxr]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hr1.le (by omega)) hx0.le
    have h4 : r * r - 1 ≤ 4 * (1 - x * r ^ (2 * k)) := by
      refine le_of_mul_le_mul_right ?_ hr0
      linarith
    linarith [le_abs_self (1 - x * r ^ (2 * k))]
  · -- above the crossing: `x r^(2k) ≥ r`
    have h3 : r ≤ x * r ^ (2 * k) := by
      calc r = x * r ^ (2 * K + 2) := by rw [pow_succ, ← mul_assoc, hxr, one_mul]
        _ ≤ x * r ^ (2 * k) :=
          mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hr1.le (by omega)) hx0.le
    have h4 : r * r - 1 ≤ 4 * (r - 1) := by nlinarith
    rw [abs_sub_comm]
    linarith [le_abs_self (x * r ^ (2 * k) - 1)]

end QOU.QPochhammer.HalfwayGrid
