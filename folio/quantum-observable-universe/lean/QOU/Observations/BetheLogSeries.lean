import Mathlib.Algebra.Field.GeomSum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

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

end QOU.Observations.BetheLogSeries
