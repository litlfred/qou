import Mathlib.Algebra.Field.GeomSum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace QOU.Observations.BetheLogSeries

/-- The substitution `y = (1-w)/(1+w)` turns the k-th term of the 1S Bethe-log series
(k = n + 2) into `K w^(2n+1) (1+w)^3 ((K+1) w^2 - (K-1)) / ((K-1) + (K+1) w)`. -/
theorem term_substitution {F : Type*} [Field F] (n : ℕ) (K w : F)
    (hw : 1 + w ≠ 0) (hd : (K - 1) + (K + 1) * w ≠ 0) (h2 : (2 : F) ≠ 0) :
    let y := (1 - w) / (1 + w)
    16 * K * (y - 1) ^ (2 * n + 1) * (y ^ 2 - 2 * K * y + 1)
        / ((y + 1) ^ (2 * n + 7) * (y - K)) * (2 / (1 + w) ^ 2)
      = K * w ^ (2 * n + 1) * (1 + w) ^ 3 * ((K + 1) * w ^ 2 - (K - 1))
        / ((K - 1) + (K + 1) * w) := by
  intro y
  have hy1 : y - 1 = -(2 * w) / (1 + w) := by simp only [y]; field_simp; ring
  have hy2 : y + 1 = 2 / (1 + w) := by simp only [y]; field_simp; ring
  have hyq : y ^ 2 - 2 * K * y + 1 = 2 * ((1 - K) + (1 + K) * w ^ 2) / (1 + w) ^ 2 := by
    simp only [y]; field_simp; ring
  have hyk : y - K = -((K - 1) + (K + 1) * w) / (1 + w) := by simp only [y]; field_simp; ring
  rw [hy1, hy2, hyq, hyk, div_pow, div_pow, neg_pow, mul_pow]
  have h2w : (2 : F) ^ (2 * n + 7) = 2 ^ (2 * n + 1) * 64 := by rw [show 2 * n + 7 = 2 * n + 1 + 6 by ring, pow_add]; norm_num
  have hw' : (1 + w) ^ (2 * n + 7) = (1 + w) ^ (2 * n + 1) * (1 + w) ^ 6 := by rw [← pow_add]
  have hneg : (-1 : F) ^ (2 * n + 1) = -1 := by rw [pow_succ, pow_mul]; simp
  rw [h2w, hw', hneg]
  have h2p : (2 : F) ^ (2 * n + 1) ≠ 0 := pow_ne_zero _ h2
  have hwp : (1 + w) ^ (2 * n + 1) ≠ 0 := pow_ne_zero _ hw
  have h64 : (64 : F) ≠ 0 := by
    have := pow_ne_zero 6 h2; norm_num at this; exact this
  have hd' : -(K - 1 + (K + 1) * w) ≠ 0 := neg_ne_zero.mpr hd
  field_simp
  ring

/-- Division with remainder: `(w^2 - a)/(w + a) = (w - a) + a(a-1)/(w + a)`. -/
theorem division_step {F : Type*} [Field F] (a w : F) (h : w + a ≠ 0) :
    (w ^ 2 - a) / (w + a) = (w - a) + a * (a - 1) / (w + a) := by
  field_simp; ring

/-- The geometric division that makes `∫₀¹ w^m/(w+a) dw` a polynomial in `a` plus
`(-a)^m ln((1+a)/a)`: `w^m = (w+a) Σ_{i<m} w^(m-1-i) (-a)^i + (-a)^m`. -/
theorem power_over_linear {R : Type*} [CommRing R] (m : ℕ) (a w : R) :
    w ^ m = (w + a) * (∑ i ∈ Finset.range m, w ^ i * (-a) ^ (m - 1 - i)) + (-a) ^ m := by
  have := (Commute.all w (-a)).geom_sum₂_mul m
  rw [sub_neg_eq_add] at this
  rw [mul_comm, this]; ring

/-! ### The constant r_N of the nS series

The small-`y` Laplace limit is `M(t) = 4 t² Σ_{j<N} C(N,j) C(N-1,j) t^{2j} / (1+t)^{2N}` and
`r_N = ½ ∫₀^∞ (4N/(1+t) − M(t)/t) dt`. Expanding the numerator over `(1+t)^{2N}` and using
`∫₀^∞ t^m/(1+t)^{2N} dt = m! (2N−2−m)! / (2N−1)!` gives the finite closed form `rClosed`.
The beta-integral step itself is analysis and is not formalised here; `beta_coeff` is the
algebraic identity that turns the `4N/(1+t)` part into a harmonic number. -/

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
