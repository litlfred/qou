/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Ring.Defs

/-!
# The last proton and neutron in a nucleus that is one word

`word n = qⁿ⁺¹ + pⁿ⁺¹ - (q + p)`, with `p = q⁻¹`, is the energy of one spinor strand around isospin
`n/2`, in units of its scale.  A nucleus with least isospin has `n = |N - Z|`.

`gain m` is the joint gain of the last proton and the last neutron in a nucleus with excess `m`:
its two neighbours with one nucleon less, minus itself and the neighbour with one of each less.
It has no argument for `N` or `Z` being odd.

* `gain_succ`: the value is `(q + p - 2)(qᵐ⁺² + pᵐ⁺²)` at excess `m + 1`.
* `gain_zero`: at `N = Z` it is that expression, continued to excess `0`, plus `(q - p)²`.
* `gain_pos`: the gain is positive in an ordered ring for `q ≠ p` positive.
-/

set_option autoImplicit false

namespace QOU.Nuclear.OneWordUnpairedPair

variable {R : Type*} [CommRing R]

/-- Energy of one spinor strand around isospin `n/2`, with `p = q⁻¹`. -/
def word (q p : R) (n : ℕ) : R := q ^ (n + 1) + p ^ (n + 1) - (q + p)

/-- Joint gain of the last proton and neutron at excess `m`.  At `m = 0` both neighbours with one
nucleon less have excess `1`. -/
def gain (q p : R) : ℕ → R
  | 0 => 2 * word q p 1 - 2 * word q p 0
  | m + 1 => word q p m + word q p (m + 2) - 2 * word q p (m + 1)

theorem gain_succ {q p : R} (h : q * p = 1) (m : ℕ) :
    gain q p (m + 1) = (q + p - 2) * (q ^ (m + 2) + p ^ (m + 2)) := by
  simp only [gain, word]
  linear_combination (-(q ^ (m + 1)) - p ^ (m + 1)) * h

/-- **At `N = Z` there is an extra gain `(q - p)²`**, for odd-odd and even-even nuclei alike. -/
theorem gain_zero (q p : R) :
    gain q p 0 = (q + p - 2) * (q + p) + (q - p) ^ 2 := by
  simp only [gain, word]
  ring

theorem gain_zero_factor {q p : R} (h : q * p = 1) :
    gain q p 0 = 2 * (q + p - 2) * (q + p + 1) := by
  simp only [gain, word]
  linear_combination (-4 : R) * h

theorem gain_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q p : R}
    (h : q * p = 1) (hq : 0 < q) (hp : 0 < p) (hne : q ≠ p) (m : ℕ) : 0 < gain q p m := by
  have h1 : 0 < (q - p) ^ 2 := by
    have : q - p ≠ 0 := sub_ne_zero.2 hne
    positivity
  have h2 : 0 < q + p - 2 := by
    by_contra hle
    have : (q - p) ^ 2 = (q + p - 2) * (q + p + 2) := by linear_combination (-4 : R) * h
    have h3 : (q + p - 2) * (q + p + 2) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (not_lt.1 hle) (by linarith)
    linarith
  cases m with
  | zero => rw [gain_zero]; positivity
  | succ m => rw [gain_succ h]; positivity

end QOU.Nuclear.OneWordUnpairedPair
