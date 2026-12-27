import QOU.BringsSurface.BringCoverSide
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# The rotations of `Δ(2,4,5)` over `ℝ`

The data of `QOU.BringsSurface.BringCoverSide.Data` exist over `ℝ`: `A = √2/2`, `φ = (1 + √5)/2`,
and `B` the larger root of `B² + φB + 1/2`. So the central element of
`⟨x, y, w | x² = y⁴ = w⁵ = xyw⟩` has infinite order, with no hypothesis left.

Archimedean step: `real_rotations`, the existence of the three square roots in `ℝ`. Everything it
is applied to is proved over an ordered commutative ring in `QOU.BringsSurface.BringCoverSide`.
-/

open Real

namespace QOU.BringsSurface.BringCoverSide

/-- **The three rotations exist over `ℝ`**, with `A = √2/2` and `φ = (1 + √5)/2`. So in
`⟨x, y, w | x² = y⁴ = w⁵ = xyw⟩` the central element `h` has infinite order. -/
theorem real_rotations :
    (∃ D : Data ℝ, D.A = √2 / 2 ∧ D.φ = (1 + √5) / 2) ∧
      ∀ n : ℕ, 0 < n → (h : TriangleLift 2 4 5) ^ n ≠ 1 := by
  have h5 : √5 ^ 2 = (5 : ℝ) := Real.sq_sqrt (by norm_num)
  have h2 : √2 ^ 2 = (2 : ℝ) := Real.sq_sqrt (by norm_num)
  have h51 : (1 : ℝ) < √5 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have hg : ((1 + √5) / 2 : ℝ) ^ 2 = (1 + √5) / 2 + 1 := by linear_combination (1 / 4) * h5
  have hs : √((1 + √5) / 2 - 1) ^ 2 = (1 + √5) / 2 - 1 := Real.sq_sqrt (by linarith)
  have hs0 := Real.sqrt_nonneg ((1 + √5) / 2 - 1)
  have hlt : √((1 + √5) / 2 - 1) < (1 + √5) / 2 := by
    rw [Real.sqrt_lt' (by linarith), hg]; linarith
  let D : Data ℝ :=
    { A := √2 / 2
      B := (√((1 + √5) / 2 - 1) - (1 + √5) / 2) / 2
      φ := (1 + √5) / 2
      A_pos := by positivity
      A_sq := by linear_combination (1 / 2) * h2
      φ_pos := by linarith
      φ_sq := hg
      B_neg := by linarith
      C_pos := by linarith
      det := by linear_combination (1 / 4) * h2 - (1 / 4) * hs + (1 / 4) * hg }
  exact ⟨⟨D, rfl, rfl⟩, fun n hn => D.h_pow_ne_one n hn⟩

end QOU.BringsSurface.BringCoverSide
