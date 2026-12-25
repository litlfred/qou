import QOU.BraidsAndKnots.RibbonTwistRemainder
import QOU.Core.ExactJetRemainders

/-!
# `QOU.BraidsAndKnots.RibbonTwistExact` — the framing change with no remainder

`RibbonTwistRemainder` expands `q^{2m}` to second order in `h = q - q⁻¹`. No expansion is needed:
`q^{2m} - 1 = h q^m [m]` for every integer `m`, with `[m]` the balanced `q`-integer and `[-m] = -[m]`.
Summed over the blocks, the framing change of a trace is `h` times one weighted sum:

    ∑ yᵢ χᵢ q^{2wκᵢ} - ∑ yᵢ χᵢ = h ∑ yᵢ χᵢ q^{wκᵢ} [wκᵢ].

At `q = 1` the term `q^m [m]` is `m`, which is the first-order coefficient. Over a commutative ring, with
`q qi = 1`.
-/

namespace QOU.BraidKnot.RibbonTwistExact

open Finset QOU.Core.ExactJetRemainders QOU.BraidKnot.RibbonTwistRemainder

variable {R : Type*} [CommRing R]

/-- `q^m [m]` for an integer `m`. -/
def powBal (q qi : R) : ℤ → R
  | (n : ℕ) => q ^ n * bal q qi n
  | Int.negSucc n => -(qi ^ (n + 1) * bal q qi (n + 1))

/-- `q^{2m} - 1 = h q^m [m]` for every integer `m`. -/
theorem twistPow_sub_one (q qi : R) (hq : q * qi = 1) (m : ℤ) :
    twistPow q qi m - 1 = (q - qi) * powBal q qi m := by
  cases m with
  | ofNat n => exact fullTwist_eigenvalue q qi hq n
  | negSucc n =>
    have h := fullTwist_eigenvalue qi q (by rw [mul_comm, hq]) (n + 1)
    rw [← bal_comm] at h
    simp only [twistPow, powBal]
    linear_combination h

/-- At `q = 1`, `q^m [m] = m`. -/
theorem powBal_one (m : ℤ) : powBal (1 : R) 1 m = m := by
  cases m with
  | ofNat n => simp [powBal, bal]
  | negSucc n => simp [powBal, bal, Int.negSucc_eq]

/-- **The framing change, exactly.** -/
theorem framing_change_exact {ι : Type*} [Fintype ι] (q qi : R) (hq : q * qi = 1) (y χ : ι → R)
    (κ : ι → ℤ) (w : ℤ) :
    ∑ i, y i * χ i * twistPow q qi (w * κ i) - ∑ i, y i * χ i =
      (q - qi) * ∑ i, y i * χ i * powBal q qi (w * κ i) := by
  rw [← sum_sub_distrib, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  linear_combination y i * χ i * twistPow_sub_one q qi hq (w * κ i)

end QOU.BraidKnot.RibbonTwistExact
