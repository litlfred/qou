import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# 1S / nS Bethe-log series: the ring lemmas

The algebra behind `QOU.Transcendental.Observations.BetheLogSeries`, stated over a commutative
ring (or over `ℕ`, `ℚ` for the exact constants). No analysis here: the integrals, limits and
logarithms live in the one-statement modules under
`QOU/Transcendental/Observations/BetheLogSeries/`.
-/

namespace QOU.Observations.BetheLogSeries

/-- Division with remainder, cleared: `w² − a = (w + a)(w − a) + a(a − 1)`, i.e.
`(w² − a)/(w + a) = (w − a) + a(a−1)/(w + a)` wherever `w + a` is invertible. -/
theorem division_step {R : Type*} [CommRing R] (a w : R) :
    w ^ 2 - a = (w + a) * (w - a) + a * (a - 1) := by
  ring

/-- The geometric division that makes `∫₀¹ w^m/(w+a) dw` a polynomial in `a` plus
`(-a)^m ln((1+a)/a)`: `w^m = (w+a) Σ_{i<m} w^(m-1-i) (-a)^i + (-a)^m`. -/
theorem power_over_linear {R : Type*} [CommRing R] (m : ℕ) (a w : R) :
    w ^ m = (w + a) * (∑ i ∈ Finset.range m, w ^ i * (-a) ^ (m - 1 - i)) + (-a) ^ m := by
  have := (Commute.all w (-a)).geom_sum₂_mul m
  rw [sub_neg_eq_add] at this
  rw [mul_comm, this]; ring

/-- `C(n,m) · m! · (n-1-m)! · (n-m) = n!` for `m < n`: so
`C(n,m) m! (n-1-m)! / n! = 1/(n-m)`, the step that makes `Σ_m C(2N-1,m) m!(2N-2-m)!/(2N-1)!`
equal to the harmonic number `H_{2N-1}`. -/
theorem beta_coeff (n m : ℕ) (h : m < n) :
    n.choose m * m.factorial * (n - 1 - m).factorial * (n - m) = n.factorial := by
  have hnm : n - m = (n - 1 - m) + 1 := by omega
  have key := Nat.choose_mul_factorial_mul_factorial h.le
  rw [hnm, Nat.factorial_succ] at key
  rw [hnm, ← key]; ring

/-- Closed form of the nS constant: `r_N = 2N H_{2N-1} − 2 Σ_{j ≤ N-2} C(N,j) C(N-1,j)
(2j+1)! (2N-3-2j)! / (2N-1)!`. -/
def rClosed (N : ℕ) : ℚ :=
  2 * N * ∑ i ∈ Finset.range (2 * N - 1), (1 : ℚ) / (i + 1)
    - 2 * ∑ j ∈ Finset.range (N - 1),
        ((N.choose j * (N - 1).choose j * (2 * j + 1).factorial * (2 * N - 3 - 2 * j).factorial : ℕ) : ℚ)
          / ((2 * N - 1).factorial : ℚ)


theorem rClosed_one : rClosed 1 = 2 := by
  norm_num [rClosed, Finset.sum_range_succ, Nat.choose, Nat.factorial]


theorem rClosed_two : rClosed 2 = 7 := by
  norm_num [rClosed, Finset.sum_range_succ, Nat.choose, Nat.factorial]


theorem rClosed_three : rClosed 3 = 13 := by
  norm_num [rClosed, Finset.sum_range_succ, Nat.choose, Nat.factorial]


theorem rClosed_four : rClosed 4 = 59 / 3 := by
  norm_num [rClosed, Finset.sum_range_succ, Nat.choose, Nat.factorial]

end QOU.Observations.BetheLogSeries
