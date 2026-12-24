import Mathlib.Tactic

/-!
# Connected-channel block signs at A = 2, 3 and the Pauli column count

Closed forms for the connected-trace block characters of the full twist
`c^A` in `H_A(q)` at `A = 2, 3` (computed exactly, convention-free, as
rational functions of `q`), written in `x = q²`, with sign lemmas for `x > 1`.
Plus the elementary counting fact behind the Wigner `λ₁ ≤ 4` cap.

Scope: only the algebra of these rational functions and the count are proved.
The identification of these functions with the connected block characters of
`Δ²` is a computation recorded in
`computations/probes/a3_connected_channel/`, not proved here, and no
measured value enters. Over `ℝ` because the signs use the order `x > 1`
(archimedean, §7c).
-/

namespace QOU.MassTheory.PauliColumnCapBlocks

/-- A = 2, one-row block numerator `q⁴ − q² + 1` in `x = q²`. -/
theorem a2_row_pos {x : ℝ} (hx : 1 < x) : 0 < x ^ 2 - x + 1 := by nlinarith

/-- A = 2, two-row block is the negative of the one-row numerator over `q³`. -/
theorem a2_col_neg {x q : ℝ} (hx : 1 < x) (hq : 0 < q) :
    -(x ^ 2 - x + 1) / q ^ 3 < 0 := by
  have h := a2_row_pos hx
  have : 0 < q ^ 3 := by positivity
  rw [div_neg_iff]; right; exact ⟨by linarith, this⟩

/-- A = 3, `(3)`: numerator `q¹⁰ − 2q⁶ + 3q⁴ − 2q² + 1` is positive. -/
theorem a3_row3_pos {x : ℝ} (hx : 1 < x) :
    0 < x ^ 5 - 2 * x ^ 3 + 3 * x ^ 2 - 2 * x + 1 := by
  nlinarith [sq_nonneg (x ^ 2 - 1), sq_nonneg (x - 1), mul_pos (sub_pos.2 hx) (sub_pos.2 hx),
    pow_pos (sub_pos.2 hx) 3, pow_pos (sub_pos.2 hx) 5, pow_pos (sub_pos.2 hx) 4,
    pow_pos (sub_pos.2 hx) 2]

/-- A = 3, `(2,1)`: numerator `2q⁸ − 4q⁶ + 5q⁴ − 4q² + 2` is positive, so the
block (with its minus sign) is negative. -/
theorem a3_row21_numerator_pos {x : ℝ} (hx : 1 < x) :
    0 < 2 * x ^ 4 - 4 * x ^ 3 + 5 * x ^ 2 - 4 * x + 2 := by
  nlinarith [sq_nonneg (x ^ 2 - x), sq_nonneg (x - 1), sq_nonneg (x ^ 2 - 1),
    mul_pos (sub_pos.2 hx) (sub_pos.2 hx)]

theorem a3_row21_neg {x q : ℝ} (hx : 1 < x) (hq : 0 < q) :
    -(2 * x ^ 4 - 4 * x ^ 3 + 5 * x ^ 2 - 4 * x + 2) / q ^ 4 < 0 := by
  have h := a3_row21_numerator_pos hx
  have : 0 < q ^ 4 := by positivity
  rw [div_neg_iff]; right; exact ⟨by linarith, this⟩

/-- A = 3, `(1,1,1)`: numerator `q¹⁰ − 2q⁸ + 3q⁶ − 2q⁴ + 1` is positive.
(Its Markov weight vanishes in convention D, so it does not enter the trace.) -/
theorem a3_row111_pos {x : ℝ} (hx : 1 < x) :
    0 < x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - 2 * x ^ 2 + 1 := by
  nlinarith [sq_nonneg (x ^ 2 - x), sq_nonneg (x - 1), sq_nonneg (x ^ 2 - 1),
    mul_pos (sub_pos.2 hx) (sub_pos.2 hx), pow_pos (sub_pos.2 hx) 3,
    pow_pos (sub_pos.2 hx) 5, pow_pos (sub_pos.2 hx) 4]

/-- Counting: a partition with at most two rows and first row at most `4`
has at most `8` boxes, so none exists for `A ≥ 9`. -/
theorem two_row_cap_size {a b : ℕ} (hba : b ≤ a) (ha : a ≤ 4) : a + b ≤ 8 := by omega

theorem no_two_row_of_ge_nine {A a b : ℕ} (hA : 9 ≤ A) (hsz : a + b = A)
    (hba : b ≤ a) (ha : a ≤ 4) : False := by omega

end QOU.MassTheory.PauliColumnCapBlocks
