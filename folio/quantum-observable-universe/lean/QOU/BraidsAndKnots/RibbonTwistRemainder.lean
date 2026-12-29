/-
Copyright (c) 2026 litlfred. All rights reserved.

# The ribbon-twist eigenvalue to second order, with an explicit remainder

`prop:chirality-writhe-ribbon-derivation`. The full twist acts on the channel
`λ` by `q^{2κ_λ}`, and a writhe-`w` framing change multiplies the channel by
`q^{2wκ_λ}`. This module proves, ring-first (`q · qi = 1`, `h = q − qi`), that
for every integer `m`

  `(q + 1)² (qi + 1)² (q^{2m} − 1 − m h) = h² · rem m`

with `rem m` an explicit polynomial in `q, qi`, and then sums this over the
Wedderburn channels of a Markov trace. Since `(q + 1)² (qi + 1)²` equals `16`
at `q = 1`, dividing by it leaves a remainder that is regular at `q = 1`: this
is the precise content of the `O(h²)` in the statement.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring


namespace QOU.BraidKnot.RibbonTwistRemainder

open Finset

variable {R : Type*} [CommRing R]

/-- `G n q = Σ_{k<n} Σ_{j≤2k} q^j`; its value at `q = 1` is `n²`. -/
def G (n : ℕ) (q : R) : R := ∑ k ∈ range n, ∑ j ∈ range (2 * k + 1), q ^ j

/-- **Non-negative exponent.** `(q + 1)² (q^{2n} − 1 − n h) = h² · q (q + 1) G n q`. -/
theorem twist_remainder_nat (q qi : R) (hq : q * qi = 1) (n : ℕ) :
    (q + 1) ^ 2 * (q ^ (2 * n) - 1 - (n : R) * (q - qi))
      = (q - qi) ^ 2 * (q * (q + 1) * G n q) := by
  induction n with
  | zero => simp [G]
  | succ n ih =>
    have hS : (∑ j ∈ range (2 * n + 1), q ^ j) * (q - 1) = q * q ^ (2 * n) - 1 := by
      rw [geom_sum_mul]; ring
    have hG : G (n + 1) q = G n q + ∑ j ∈ range (2 * n + 1), q ^ j := by
      simp [G, sum_range_succ]
    rw [hG]
    set S := ∑ j ∈ range (2 * n + 1), q ^ j
    set X := q ^ (2 * n)
    have hX : q ^ (2 * (n + 1)) = q ^ 2 * X := by rw [mul_add, pow_add, mul_one]; ring
    rw [hX]
    push_cast
    linear_combination ih
      + ((-q ^ 3 + 2 * q ^ 2 * qi - 2 * q ^ 2 - q * qi ^ 2 + 4 * q * qi - 2 * q - 2 * qi ^ 2
            + 4 * qi - 2) - qi * (2 - 2 * qi)) * hS
      + ((2 - 2 * qi) * (S - X) + (2 * X * q ^ 2 - X * q * qi + 4 * X * q - 2 * X * qi + 3 * X
            - q + qi - 2)) * hq

/-- The framing eigenvalue `q^{2m}` for an integer `m`, ring-first:
`q^{2m}` for `m ≥ 0` and `qi^{2|m|}` for `m < 0`. -/
def twistPow (q qi : R) : ℤ → R
  | (n : ℕ) => q ^ (2 * n)
  | Int.negSucc n => qi ^ (2 * (n + 1))

/-- The explicit second-order remainder for exponent `m`. -/
def rem (q qi : R) : ℤ → R
  | (n : ℕ) => (qi + 1) ^ 2 * (q * (q + 1) * G n q)
  | Int.negSucc n => (q + 1) ^ 2 * (qi * (qi + 1) * G (n + 1) qi)

/-- **Every integer exponent.** `(q + 1)² (qi + 1)² (q^{2m} − 1 − m h) = h² · rem m`. -/
theorem twist_remainder (q qi : R) (hq : q * qi = 1) (m : ℤ) :
    (q + 1) ^ 2 * (qi + 1) ^ 2 * (twistPow q qi m - 1 - (m : R) * (q - qi))
      = (q - qi) ^ 2 * rem q qi m := by
  cases m with
  | ofNat n =>
    have := twist_remainder_nat q qi hq n
    simp only [twistPow, rem, Int.ofNat_eq_coe, Int.cast_natCast]
    linear_combination (qi + 1) ^ 2 * this
  | negSucc n =>
    have := twist_remainder_nat qi q (by rw [mul_comm]; exact hq) (n + 1)
    simp only [twistPow, rem, Int.cast_negSucc]
    push_cast at this ⊢
    linear_combination (q + 1) ^ 2 * this

/-- `rem` at `q = qi = 1` is `8 m²`: after dividing by `(q + 1)² (qi + 1)² = 16`
the second-order coefficient is `m²/2`, the value `q^{2m} = 1 + m h + (m²/2) h² + …`
predicts. -/
theorem rem_at_one (m : ℤ) : rem (1 : R) 1 m = 8 * (m : R) ^ 2 := by
  have hG : ∀ n : ℕ, G n (1 : R) = (n : R) ^ 2 := by
    intro n
    induction n with
    | zero => simp [G]
    | succ n ih =>
      simp only [G, sum_range_succ, one_pow, sum_const, card_range, nsmul_eq_mul, mul_one] at ih ⊢
      rw [ih]; push_cast; ring
  cases m with
  | ofNat n => simp only [rem, hG, Int.ofNat_eq_coe, Int.cast_natCast]; ring
  | negSucc n => simp only [rem, hG, Int.cast_negSucc]; push_cast; ring

/-- **`prop:chirality-writhe-ribbon-derivation`, ring-first.** Let a Markov
trace have Wedderburn channels `i : Fin k` with weights `y i`, character
values `χ i` and total contents `κ i`, and let the writhe be `w`. With
`U = Σ y χ` (the untwisted trace), `T = Σ y χ q^{2wκ}` (the twisted trace) and
`K = Σ y χ κ`,

  `(q + 1)² (qi + 1)² (T − U − w h K) = h² · Σ y χ rem(wκ)`.

So `T / U = 1 + w h (K / U) + h² ρ` with
`ρ = Σ y χ rem(wκ) / ((q + 1)² (qi + 1)² U)`, regular at `q = 1` when `U` is
nonzero there. -/
theorem chirality_writhe_ribbon_remainder {k : ℕ} (q qi : R) (hq : q * qi = 1)
    (w : ℤ) (y χ : Fin k → R) (κ : Fin k → ℤ) :
    (q + 1) ^ 2 * (qi + 1) ^ 2
        * (∑ i, y i * χ i * twistPow q qi (w * κ i) - ∑ i, y i * χ i
            - (w : R) * (q - qi) * ∑ i, y i * χ i * (κ i : R))
      = (q - qi) ^ 2 * ∑ i, y i * χ i * rem q qi (w * κ i) := by
  have hterm : ∀ i, (q + 1) ^ 2 * (qi + 1) ^ 2
      * (y i * χ i * twistPow q qi (w * κ i) - y i * χ i
          - (w : R) * (q - qi) * (y i * χ i * (κ i : R)))
      = (q - qi) ^ 2 * (y i * χ i * rem q qi (w * κ i)) := by
    intro i
    have := twist_remainder q qi hq (w * κ i)
    push_cast at this
    linear_combination y i * χ i * this
  rw [mul_sum, mul_sum, ← sum_sub_distrib, ← sum_sub_distrib, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [← hterm i]

end QOU.BraidKnot.RibbonTwistRemainder
