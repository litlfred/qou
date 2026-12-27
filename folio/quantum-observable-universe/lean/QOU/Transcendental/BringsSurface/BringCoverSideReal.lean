import QOU.BringsSurface.BringCoverSide
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# The rotations of `Δ(2,4,5)` over `ℝ`

The data of `QOU.BringsSurface.BringCoverSide.Data` exist over `ℝ`: `A = √2/2`, `φ = (1 + √5)/2`,
and `B` the larger root of `B² + φB + 1/2`. So the central element of
`⟨x, y, w | x² = y⁴ = w⁵ = xyw⟩` has infinite order, with no hypothesis left.
-/

open Real

namespace QOU.BringsSurface.BringCoverSide

theorem gold_sq : ((1 + √5) / 2 : ℝ) ^ 2 = (1 + √5) / 2 + 1 := by
  have h : √5 ^ 2 = (5 : ℝ) := Real.sq_sqrt (by norm_num)
  linear_combination (1 / 4) * h

theorem one_lt_gold : (1 : ℝ) < (1 + √5) / 2 := by
  have h : (1 : ℝ) < √5 := Real.lt_sqrt_of_sq_lt (by norm_num)
  linarith

/-- The three rotations over `ℝ`. -/
noncomputable def realData : Data ℝ where
  A := √2 / 2
  B := (√((1 + √5) / 2 - 1) - (1 + √5) / 2) / 2
  φ := (1 + √5) / 2
  A_pos := by positivity
  A_sq := by rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  φ_pos := by positivity
  φ_sq := gold_sq
  B_neg := by
    have h : √((1 + √5) / 2 - 1) < (1 + √5) / 2 := by
      rw [Real.sqrt_lt' (by positivity), gold_sq]; linarith
    linarith
  C_pos := by
    have h := Real.sqrt_nonneg ((1 + √5) / 2 - 1)
    have h' := one_lt_gold
    linarith
  det := by
    have h : √((1 + √5) / 2 - 1) ^ 2 = (1 + √5) / 2 - 1 :=
      Real.sq_sqrt (by linarith [one_lt_gold])
    have h2 : √2 ^ 2 = (2 : ℝ) := Real.sq_sqrt (by norm_num)
    linear_combination (1 / 4) * h2 - (1 / 4) * h + (1 / 4) * gold_sq

/-- **In `⟨x, y, w | x² = y⁴ = w⁵ = xyw⟩` the central element `h` has infinite order.** -/
theorem h_infinite_order (n : ℕ) (hn : 0 < n) : (h : TriangleLift 2 4 5) ^ n ≠ 1 :=
  realData.h_pow_ne_one n hn

end QOU.BringsSurface.BringCoverSide
