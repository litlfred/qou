import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Backing for `prop:qbeta-c8-c10-silver-rationals`

Over any field `K` of characteristic `≠ 2` containing a square root `s` of `2`
(e.g. `ℝ` with `s = √2`), put `q = 1 + s` (the silver ratio). Then `q ≠ 0`,
`q⁻¹ = s − 1`, `[2]_q = q + q⁻¹ = 2s`, `[2]_q² = 8`, `[3]_q = q² + 1 + q⁻² = 7`,
so the Hoefsmit parameter is `b² = [3]_q/[2]_q² = 7/8` and
`1 − b² = 1/[2]_q² = 1/8`. With the seed `c₃ = −2` (an input of the statement),
the closed forms evaluate to

  `c₈ = c₃² b⁴ = 49/16`, `c₉ = c₃³ b² = −7`, `c₁₀ = c₃² b⁶ = 343/128`.

The irrational `q` cancels: everything depends on `q` only through `[2]_q² = 8`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/qbeta-c8-c10-silver-rationals.md
-/

namespace QOU.MassTheory.Backing.QBetaC8C10SilverRationals

variable {K : Type*} [Field K]

/-- **`prop:qbeta-c8-c10-silver-rationals`.** At `q = 1 + s`, `s² = 2`:
`b² = 7/8`, `1 − b² = 1/[2]_q²`, and with `c₃ = −2` the three rungs take the
stated rational values. -/
theorem qbeta_c8_c10_silver_rationals (s : K) (hs : s ^ 2 = 2) (h2 : (2 : K) ≠ 0) :
    let q : K := 1 + s
    let br2 : K := q + q⁻¹
    let br3 : K := q ^ 2 + 1 + q⁻¹ ^ 2
    let b2 : K := br3 / br2 ^ 2
    let c3 : K := -2
    q⁻¹ = s - 1 ∧ br2 ^ 2 = 8 ∧ br3 = 7 ∧ b2 = 7 / 8 ∧ 1 - b2 = 1 / br2 ^ 2 ∧
      c3 ^ 2 * b2 ^ 2 = 49 / 16 ∧ c3 ^ 3 * b2 = -7 ∧ c3 ^ 2 * b2 ^ 3 = 343 / 128 := by
  intro q br2 br3 b2 c3
  have hqinv : q⁻¹ = s - 1 := by
    have hprod : q * (s - 1) = 1 := by
      simp only [q]; linear_combination hs
    exact inv_eq_of_mul_eq_one_right hprod
  have hbr2 : br2 ^ 2 = 8 := by
    simp only [br2, hqinv, q]; linear_combination 4 * hs
  have hbr3 : br3 = 7 := by
    simp only [br3, hqinv, q]; linear_combination 2 * hs
  have h8 : (8 : K) ≠ 0 := by
    have := mul_ne_zero (mul_ne_zero h2 h2) h2; norm_num at this; exact this
  have h16 : (16 : K) ≠ 0 := by
    have := mul_ne_zero h8 h2; norm_num at this; exact this
  have h128 : (128 : K) ≠ 0 := by
    have := mul_ne_zero (mul_ne_zero h16 h2) (mul_ne_zero h2 h2); norm_num at this; exact this
  have hb2 : b2 = 7 / 8 := by simp only [b2, hbr2, hbr3]
  refine ⟨hqinv, hbr2, hbr3, hb2, ?_, ?_, ?_, ?_⟩
  · rw [hb2, hbr2]; field_simp; norm_num
  · rw [hb2]; simp only [c3]; field_simp; norm_num
  · rw [hb2]; simp only [c3]; field_simp; norm_num
  · rw [hb2]; simp only [c3]; field_simp; norm_num

end QOU.MassTheory.Backing.QBetaC8C10SilverRationals
