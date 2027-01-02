import QOU.Core.QGammaTower

/-!
# QOU.Core.QRothe — Rothe's finite q-binomial theorem, division-free

Place 3 of the q-Gamma plan (issue #11976, `docs/audits/2026-12-05-q-gamma-one-statement-and-what-does-not-fold.md`)
is the Jackson sum as a series in `z`. Its algebraic core is Rothe's finite q-binomial theorem, the
stage-`n` form of Euler's expansion of `(z;q)_∞`:

  `(z;q)_n = Σ_{k ≤ n} (-1)^k q^{k(k-1)/2} [n choose k]_q z^k`.

It holds over any commutative ring, with no division and no order. The limit `n → ∞`
(the Euler series, convergent for `|q| < 1`) is the analytic step and is not here.

* `gauss q n k`: the Gaussian coefficient `[n choose k]_q`, by the Pascal rule
  `[n+1, k+1] = [n, k] + q^{k+1} [n, k+1]`, zero for `k > n`.
* `gauss_eq_qBinom`: it agrees with `QGammaTower.qBinom` (`[k+m choose k]_q`).
* `cPoch_succ_shift`: `(z;q)_{n+1} = (1 − z) (zq;q)_n`.
* `rothe`: the theorem.

No empirical value enters this file.

-- Ref: [gasper-rahman-2004] G. Gasper, M. Rahman, *Basic Hypergeometric Series*, 2nd ed.,
--   CUP 2004, Ex. 1.2(vi) (Rothe 1811); Andrews, *The Theory of Partitions*, Thm. 3.3.
-/

namespace QOU.Core.QRothe

open Finset QOU.Core.QGammaTower

variable {R : Type*} [CommRing R] (q : R)

/-- The triangular numbers `k(k-1)/2`, as `Σ_{i<k} i`. -/
def tri (k : ℕ) : ℕ := ∑ i ∈ range k, i

@[simp] theorem tri_zero : tri 0 = 0 := rfl

theorem tri_succ (k : ℕ) : tri (k + 1) = tri k + k := by
  simp [tri, sum_range_succ]

/-- The Gaussian coefficient `[n choose k]_q`, by Pascal's rule. -/
def gauss : ℕ → ℕ → R
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => gauss n k + q ^ (k + 1) * gauss n (k + 1)

@[simp] theorem gauss_zero_right (n : ℕ) : gauss q n 0 = 1 := by
  cases n <;> rfl

theorem gauss_succ_succ (n k : ℕ) :
    gauss q (n + 1) (k + 1) = gauss q n k + q ^ (k + 1) * gauss q n (k + 1) := rfl

theorem gauss_eq_zero_of_lt : ∀ {n k : ℕ}, n < k → gauss q n k = 0
  | 0, _ + 1, _ => rfl
  | n + 1, k + 1, h => by
    rw [gauss_succ_succ, gauss_eq_zero_of_lt (by omega), gauss_eq_zero_of_lt (by omega),
      mul_zero, add_zero]

theorem gauss_self : ∀ k : ℕ, gauss q k k = 1
  | 0 => rfl
  | k + 1 => by
    rw [gauss_succ_succ, gauss_self k, gauss_eq_zero_of_lt q (by omega), mul_zero, add_zero]

/-- `gauss` is the q-binomial of `QGammaTower`: `[k+m choose k]_q = qBinom k m`. -/
theorem gauss_eq_qBinom : ∀ k m : ℕ, gauss q (k + m) k = qBinom q k m
  | 0, m => by simp [qBinom]
  | k + 1, 0 => by
    rw [Nat.add_zero, gauss_self]
    simp [qBinom]
  | k + 1, m + 1 => by
    rw [show k + 1 + (m + 1) = (k + (m + 1)) + 1 by omega, gauss_succ_succ, qBinom,
      gauss_eq_qBinom k (m + 1), show k + (m + 1) = (k + 1) + m by omega,
      gauss_eq_qBinom (k + 1) m]

/-- `(q;q)_{n+1} = (q;q)_n (1 − q^{n+1})`. -/
theorem qPoch_succ (n : ℕ) : qPoch q (n + 1) = qPoch q n * (1 - q ^ (n + 1)) := by
  simp [qPoch, prod_range_succ]

/-- `(z;q)_{n+1} = (1 − z) · (zq;q)_n`. -/
theorem cPoch_succ_shift (z : R) (n : ℕ) :
    cPoch q z (n + 1) = (1 - z) * cPoch q (z * q) n := by
  unfold cPoch
  rw [prod_range_succ', pow_zero, mul_one, mul_comm]
  congr 1
  refine prod_congr rfl fun i _ => ?_
  ring

/-- **Rothe's q-binomial theorem**, over any commutative ring:
`(z;q)_n = Σ_{k ≤ n} (-1)^k q^{k(k-1)/2} [n choose k]_q z^k`. -/
theorem rothe (z : R) (n : ℕ) :
    cPoch q z n = ∑ k ∈ range (n + 1), (-1) ^ k * q ^ tri k * gauss q n k * z ^ k := by
  induction n generalizing z with
  | zero => simp
  | succ n ih =>
    rw [cPoch_succ_shift, ih (z * q)]
    -- Right side: split off `k = 0` and apply Pascal to the rest.
    conv_rhs => rw [sum_range_succ']
    simp only [gauss_succ_succ, tri_succ, pow_zero, tri_zero, gauss_zero_right, mul_one]
    -- The two halves of the Pascal split.
    have hA : ∑ k ∈ range (n + 1),
        (-1) ^ (k + 1) * q ^ (tri k + k) * gauss q n k * z ^ (k + 1) =
        -z * ∑ k ∈ range (n + 1), (-1) ^ k * q ^ tri k * gauss q n k * (z * q) ^ k := by
      rw [mul_sum]
      refine sum_congr rfl fun k _ => ?_
      rw [pow_add, pow_succ, pow_succ, mul_pow]
      ring
    have hB : 1 + ∑ k ∈ range (n + 1),
        (-1) ^ (k + 1) * q ^ (tri k + k) * (q ^ (k + 1) * gauss q n (k + 1)) * z ^ (k + 1) =
        ∑ k ∈ range (n + 1), (-1) ^ k * q ^ tri k * gauss q n k * (z * q) ^ k := by
      have hext : ∑ k ∈ range (n + 1), (-1) ^ k * q ^ tri k * gauss q n k * (z * q) ^ k =
          ∑ k ∈ range (n + 2), (-1) ^ k * q ^ tri k * gauss q n k * (z * q) ^ k := by
        conv_rhs => rw [sum_range_succ]
        rw [gauss_eq_zero_of_lt q (by omega : n < n + 1)]
        simp
      have hterm : ∀ k ∈ range (n + 1),
          (-1) ^ (k + 1) * q ^ (tri k + k) * (q ^ (k + 1) * gauss q n (k + 1)) * z ^ (k + 1) =
          (-1) ^ (k + 1) * q ^ tri (k + 1) * gauss q n (k + 1) * (z * q) ^ (k + 1) := by
        intro k _
        rw [tri_succ, mul_pow, pow_add q (tri k) k]
        ring
      rw [hext, sum_congr rfl hterm]
      conv_rhs => rw [sum_range_succ']
      simp only [pow_zero, tri_zero, gauss_zero_right, mul_one]
      ring
    have hsplit : ∑ k ∈ range (n + 1),
        (-1) ^ (k + 1) * q ^ (tri k + k) * (gauss q n k + q ^ (k + 1) * gauss q n (k + 1)) *
          z ^ (k + 1) =
        ∑ k ∈ range (n + 1), (-1) ^ (k + 1) * q ^ (tri k + k) * gauss q n k * z ^ (k + 1) +
        ∑ k ∈ range (n + 1),
          (-1) ^ (k + 1) * q ^ (tri k + k) * (q ^ (k + 1) * gauss q n (k + 1)) * z ^ (k + 1) := by
      rw [← sum_add_distrib]
      refine sum_congr rfl fun k _ => ?_
      ring
    rw [hsplit, hA]
    linear_combination -hB

/-- Non-vacuity, `n = 2`: `(1 − z)(1 − zq) = 1 − (1 + q) z + q z²`. -/
example (z : R) : cPoch q z 2 = 1 - (1 + q) * z + q * z ^ 2 := by
  have h1 : gauss q 0 1 = 0 := rfl
  have h2 : gauss q 0 2 = 0 := rfl
  rw [rothe]
  simp [sum_range_succ, tri, gauss_succ_succ, h1, h2]
  ring

end QOU.Core.QRothe
