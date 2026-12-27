import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`:
`norm_LiTwo_term_le`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- Per-term norm bound `‖xᵏ⁺¹/(k+1)²‖ ≤ |x|ᵏ⁺¹` for the `LiTwo` series. -/
theorem norm_LiTwo_term_le {x : ℝ} (k : ℕ) :
    ‖x ^ (k + 1) / ((k : ℝ) + 1) ^ 2‖ ≤ |x| ^ (k + 1) := by
  rw [Real.norm_eq_abs, abs_div, abs_pow,
    abs_of_nonneg (show (0 : ℝ) ≤ ((k : ℝ) + 1) ^ 2 by positivity)]
  have hk0 : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
  have hb : (1 : ℝ) ≤ ((k : ℝ) + 1) ^ 2 := by nlinarith [hk0]
  exact div_le_self (pow_nonneg (abs_nonneg x) (k + 1)) hb

end DilogReflection
