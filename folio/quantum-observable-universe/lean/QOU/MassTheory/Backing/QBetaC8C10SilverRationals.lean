import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Backing for `prop:qbeta-c8-c10-silver-rationals`

Over any commutative ring `R` containing a square root `s` of `2` (e.g. `ℝ` with
`s = √2`), put `q = 1 + s` (the silver ratio) and let `qi` be an inverse of `q`
(`q * qi = 1`). Then `qi = s − 1`, `[2]_q = q + qi` has `[2]_q² = 8`, and
`[3]_q = q² + 1 + qi² = 7`. The Hoefsmit parameter `b² = [3]_q/[2]_q²` is taken
through its defining equation `[2]_q² · b² = [3]_q`, so that `8 b² = 7`
(`b² = 7/8`) and `[2]_q² (1 − b²) = 1` (`1 − b² = 1/[2]_q²`). With the seed
`c₃ = −2` (an input of the statement), the closed forms evaluate, with
denominators cleared, to

  `16 c₈ = 49`, `c₉ = −7`, `128 c₁₀ = 343`, where `c₈ = c₃² b⁴`, `c₉ = c₃³ b²`,
  `c₁₀ = c₃² b⁶`,

i.e. `c₈ = 49/16`, `c₉ = −7`, `c₁₀ = 343/128` wherever `2` is invertible.
The irrational `q` cancels: everything depends on `q` only through `[2]_q² = 8`.

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/qbeta-c8-c10-silver-rationals.md
-/

namespace QOU.MassTheory.Backing.QBetaC8C10SilverRationals

variable {R : Type*} [CommRing R]

/-- **`prop:qbeta-c8-c10-silver-rationals`.** At `q = 1 + s`, `s² = 2`, with `q * qi = 1`
and `b2` the quotient `[3]_q/[2]_q²` (given by `[2]_q² · b2 = [3]_q`): `8 b² = 7`,
`[2]_q² (1 − b²) = 1`, and with `c₃ = −2` the three rungs take the stated rational values
(denominators cleared). -/
theorem qbeta_c8_c10_silver_rationals (s qi b2 : R) (hs : s ^ 2 = 2)
    (hqi : (1 + s) * qi = 1)
    (hb2 : ((1 + s) + qi) ^ 2 * b2 = (1 + s) ^ 2 + 1 + qi ^ 2) :
    let q : R := 1 + s
    let br2 : R := q + qi
    let br3 : R := q ^ 2 + 1 + qi ^ 2
    let c3 : R := -2
    qi = s - 1 ∧ br2 ^ 2 = 8 ∧ br3 = 7 ∧ 8 * b2 = 7 ∧ br2 ^ 2 * (1 - b2) = 1 ∧
      16 * (c3 ^ 2 * b2 ^ 2) = 49 ∧ c3 ^ 3 * b2 = -7 ∧ 128 * (c3 ^ 2 * b2 ^ 3) = 343 := by
  intro q br2 br3 c3
  have hqinv : qi = s - 1 := by
    have hprod : (1 + s) * (s - 1) = 1 := by linear_combination hs
    linear_combination (s - 1) * hqi - qi * hprod
  have hbr2 : br2 ^ 2 = 8 := by
    simp only [br2, hqinv, q]; linear_combination 4 * hs
  have hbr3 : br3 = 7 := by
    simp only [br3, hqinv, q]; linear_combination 2 * hs
  have h8 : 8 * b2 = 7 := by
    have : br2 ^ 2 * b2 = br3 := hb2
    rw [hbr2, hbr3] at this; exact this
  refine ⟨hqinv, hbr2, hbr3, h8, ?_, ?_, ?_, ?_⟩
  · rw [hbr2]; linear_combination -h8
  · simp only [c3]; linear_combination (8 * b2 + 7) * h8
  · simp only [c3]; linear_combination -h8
  · simp only [c3]; linear_combination (64 * b2 ^ 2 + 56 * b2 + 49) * h8

end QOU.MassTheory.Backing.QBetaC8C10SilverRationals
