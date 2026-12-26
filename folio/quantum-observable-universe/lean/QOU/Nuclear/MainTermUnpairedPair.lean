/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Monoid.Unbundled.Pow

/-!
# The main term gives an unpaired proton and neutron nothing of their own

The main term of the action takes one value on each total isospin `n / 2`, namely
`level n = qⁿ⁺¹ + pⁿ⁺¹ - (q + p)` with `q p = 1`, times a free scale `c`. That is the input here.
It is not proved in this file. A nucleon is an isospin doublet, `n = 1`. The interaction of `A`
nucleons in total isospin `n / 2` is the value on the whole minus the `A` single values, `inter`.

* `inter_triplet_sub_singlet`: for two nucleons, `T = 1` minus `T = 0` is `c (q + p) (q - p)²`.
* `lastPair W N Z` is what the last neutron and the last proton gain from each other, on top of a
  nucleus with `N` neutrons and `Z` protons.
* `lastPair_low_add`: in the least isospin `|N - Z| / 2` it is unchanged by `(N, Z) ↦ (N+k, Z+k)`.
  With `k = 1` this compares an odd–odd nucleus with an even–even one: no difference.
* `lastPair_low_diag`, `lastPair_low_off`: its value for `N = Z` and for `N = Z + m + 1`.
* `lastPair_high`: in the greatest isospin `(N + Z) / 2` it depends on `N + Z` alone.
* `level_le_succ`: over an ordered ring with `q, p > 0` the levels do not decrease with isospin, so
  the least isospin has the least level.

Which isospin a nucleus occupies, the scale `c` and its sign, ordinary spin, exclusion and
distance do not enter. The value is not an energy.
-/

set_option autoImplicit false

namespace QOU.Nuclear.MainTermUnpairedPair

section Ring

variable {R : Type*} [CommRing R]

/-- Value of the main term on total isospin `n / 2`, at scale one. -/
def level (q p : R) (n : ℕ) : R := q ^ (n + 1) + p ^ (n + 1) - (q + p)

/-- Interaction of `A` nucleons in total isospin `n / 2`: the whole minus the parts. -/
def inter (c q p : R) (A n : ℕ) : R := c * (level q p n - A * level q p 1)

/-- What the last neutron and the last proton gain from each other. -/
def lastPair (W : ℕ → ℕ → R) (N Z : ℕ) : R :=
  W (N + 1) (Z + 1) - W N (Z + 1) - W (N + 1) Z + W N Z

/-- The nucleus in its least isospin `|N - Z| / 2`. -/
def low (c q p : R) (N Z : ℕ) : R := inter c q p (N + Z) ((N : ℤ) - Z).natAbs

/-- The nucleus in its greatest isospin `(N + Z) / 2`. -/
def high (c q p : R) (N Z : ℕ) : R := inter c q p (N + Z) (N + Z)

theorem inter_triplet_sub_singlet (c : R) {q p : R} (h : q * p = 1) :
    inter c q p 2 2 - inter c q p 2 0 = c * ((q + p) * (q - p) ^ 2) := by
  simp only [inter, level]
  linear_combination (c * (q + p)) * h

/-- The same step in any nucleus: isospin 1 minus isospin 0 at fixed `A`. -/
theorem inter_one_sub_zero (c : R) {q p : R} (h : q * p = 1) (A : ℕ) :
    inter c q p A 2 - inter c q p A 0 = c * ((q + p) * (q - p) ^ 2) := by
  simp only [inter, level]
  linear_combination (c * (q + p)) * h

/-- Adding `k` neutrons and `k` protons does not change what the last pair gains. -/
theorem lastPair_low_add (c q p : R) (N Z k : ℕ) :
    lastPair (low c q p) (N + k) (Z + k) = lastPair (low c q p) N Z := by
  have e1 : (((N + k + 1 : ℕ) : ℤ) - ((Z + k + 1 : ℕ) : ℤ)) = ((N + 1 : ℕ) : ℤ) - (Z + 1 : ℕ) := by
    push_cast; ring
  have e2 : (((N + k : ℕ) : ℤ) - ((Z + k + 1 : ℕ) : ℤ)) = (N : ℤ) - (Z + 1 : ℕ) := by
    push_cast; ring
  have e3 : (((N + k + 1 : ℕ) : ℤ) - ((Z + k : ℕ) : ℤ)) = ((N + 1 : ℕ) : ℤ) - Z := by
    push_cast; ring
  have e4 : (((N + k : ℕ) : ℤ) - ((Z + k : ℕ) : ℤ)) = (N : ℤ) - Z := by push_cast; ring
  simp only [lastPair, low, inter, e1, e2, e3, e4]
  push_cast; ring

theorem lastPair_low_diag (c : R) {q p : R} (h : q * p = 1) (Z : ℕ) :
    lastPair (low c q p) Z Z = -(2 * c * ((q + p - 2) * (q + p + 1))) := by
  have e1 : (((Z + 1 : ℕ) : ℤ) - ((Z + 1 : ℕ) : ℤ)).natAbs = 0 := by omega
  have e2 : ((Z : ℤ) - ((Z + 1 : ℕ) : ℤ)).natAbs = 1 := by omega
  have e3 : (((Z + 1 : ℕ) : ℤ) - (Z : ℤ)).natAbs = 1 := by omega
  have e4 : ((Z : ℤ) - (Z : ℤ)).natAbs = 0 := by omega
  simp only [lastPair, low, inter, e1, e2, e3, e4, level]
  push_cast
  linear_combination (4 * c) * h

theorem lastPair_low_off (c : R) {q p : R} (h : q * p = 1) (Z m : ℕ) :
    lastPair (low c q p) (Z + m + 1) Z =
      -(c * ((q + p - 2) * (q ^ (m + 2) + p ^ (m + 2)))) := by
  have e1 : (((Z + m + 1 + 1 : ℕ) : ℤ) - ((Z + 1 : ℕ) : ℤ)).natAbs = m + 1 := by omega
  have e2 : (((Z + m + 1 : ℕ) : ℤ) - ((Z + 1 : ℕ) : ℤ)).natAbs = m := by omega
  have e3 : (((Z + m + 1 + 1 : ℕ) : ℤ) - (Z : ℤ)).natAbs = m + 2 := by omega
  have e4 : (((Z + m + 1 : ℕ) : ℤ) - (Z : ℤ)).natAbs = m + 1 := by omega
  simp only [lastPair, low, inter, e1, e2, e3, e4, level]
  push_cast
  linear_combination (c * (q ^ (m + 1) + p ^ (m + 1))) * h

/-- In the greatest isospin the gain sees `N + Z` only. -/
theorem lastPair_high (c : R) {q p : R} (h : q * p = 1) (N Z : ℕ) :
    lastPair (high c q p) N Z =
      c * ((q + p - 2) * (q ^ (N + Z + 2) + p ^ (N + Z + 2))) := by
  have a1 : N + 1 + (Z + 1) = N + Z + 2 := by ring
  have a2 : N + (Z + 1) = N + Z + 1 := by ring
  have a3 : N + 1 + Z = N + Z + 1 := by ring
  simp only [lastPair, high, inter, a1, a2, a3, level]
  generalize N + Z = A
  push_cast
  linear_combination (-(c * (q ^ (A + 1) + p ^ (A + 1)))) * h

end Ring

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem level_le_succ {q p : R} (hq : 0 < q) (hp : 0 < p) (h : q * p = 1) (n : ℕ) :
    level q p n ≤ level q p (n + 1) := by
  have key : level q p (n + 1) - level q p n = (q - 1) * (q ^ (n + 1) - p ^ (n + 2)) := by
    simp only [level]; linear_combination (p ^ (n + 1)) * h
  have : 0 ≤ (q - 1) * (q ^ (n + 1) - p ^ (n + 2)) := by
    rcases le_total 1 q with h1 | h1
    · have hp1 : p ≤ 1 := by nlinarith
      exact mul_nonneg (by linarith)
        (by linarith [one_le_pow₀ (n := n + 1) h1, pow_le_one₀ (n := n + 2) hp.le hp1])
    · have hp1 : 1 ≤ p := by nlinarith
      exact mul_nonneg_of_nonpos_of_nonpos (by linarith)
        (by linarith [one_le_pow₀ (n := n + 2) hp1, pow_le_one₀ (n := n + 1) hq.le h1])
  linarith

end Order

end QOU.Nuclear.MainTermUnpairedPair
