import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The termwise identity behind the q-Mehler–Heine limit

Koornwinder and Swarttouw (Trans. AMS 1992, arXiv:1208.2521, Proposition A.1) prove that for
`0 < q < 1`

  `lim_{n → ∞} ₂φ₁(q⁻ⁿ, qⁿ⁺¹ab; qa; q, qⁿx) = ₁φ₁(0; qa; q, x)`,

the limit that takes little q-Jacobi polynomials to the Hahn–Exton q-Bessel function. Their proof
rests on one exact identity between the `k`-th terms of the two series:

  `(q⁻ⁿ; q)ₖ · (qⁿ⁺¹ab; q)ₖ · (qⁿx)ᵏ
     = (-1)ᵏ q^{k(k-1)/2} xᵏ · ∏_{j<k} (1 - q^{n-j}) (1 - q^{n+1+j} ab)`,  for `k ≤ n`,

and the vanishing of the `₂φ₁` term for `k > n` (the series terminates). This file proves both
over any commutative ring in which `q` is a unit, `q⁻¹` written as `Ring.inverse q` (over a field
this is the ordinary inverse). The limit itself is proved in
`QOU.Transcendental.SpecialFunctions.QMehlerHeine.KoornwinderSwarttouw`. At the substrate value
`q₀ > 1` the statement is applied with `p = q₀⁻¹`, which lies in `(0, 1)`.

-- Ref: [koornwinderswarttouw1992] https://arxiv.org/abs/1208.2521 (Prop. A.1)
-/

namespace QOU.SpecialFunctions.QMehlerHeine

open Finset

variable {R : Type*} [CommRing R]

/-- The finite q-Pochhammer symbol `(a; q)ₖ = ∏_{i<k} (1 - a qⁱ)`. -/
def qPoch (a q : R) (k : ℕ) : R := ∏ i ∈ range k, (1 - a * q ^ i)

/-- One factor of `(q⁻ⁿ; q)ₖ`, multiplied by `qⁿ`. -/
theorem factor_mul_pow {q : R} (hq : IsUnit q) {n i : ℕ} (hi : i ≤ n) :
    (1 - Ring.inverse q ^ n * q ^ i) * q ^ n = -(q ^ i) * (1 - q ^ (n - i)) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hi
  have h : Ring.inverse q ^ (i + m) * q ^ (i + m) = 1 := by
    rw [← mul_pow, Ring.inverse_mul_cancel q hq, one_pow]
  rw [Nat.add_sub_cancel_left]
  linear_combination (-(q ^ i)) * h

/-- `(q⁻ⁿ; q)ₖ · (qⁿ)ᵏ = (-1)ᵏ q^{k(k-1)/2} ∏_{j<k} (1 - q^{n-j})` for `k ≤ n`. -/
theorem qPoch_inv_pow_mul {q : R} (hq : IsUnit q) {n k : ℕ} (hk : k ≤ n) :
    qPoch (Ring.inverse q ^ n) q k * (q ^ n) ^ k
      = (-1) ^ k * q ^ (k * (k - 1) / 2) * ∏ j ∈ range k, (1 - q ^ (n - j)) := by
  have hprod : qPoch (Ring.inverse q ^ n) q k * (q ^ n) ^ k
      = ∏ j ∈ range k, (-(q ^ j) * (1 - q ^ (n - j))) := by
    rw [qPoch, show (q ^ n) ^ k = ∏ _j ∈ range k, q ^ n by rw [prod_const, card_range],
      ← prod_mul_distrib]
    refine prod_congr rfl fun j hj => ?_
    exact factor_mul_pow hq (le_trans (Nat.le_of_lt (mem_range.mp hj)) hk)
  rw [hprod, prod_mul_distrib]
  have hneg : ∏ j ∈ range k, (-(q ^ j)) = (-1) ^ k * q ^ (k * (k - 1) / 2) := by
    rw [show (fun j => -(q ^ j)) = fun j => (-1) * q ^ j from funext fun j => by ring,
      prod_mul_distrib, prod_const, card_range, prod_pow_eq_pow_sum, sum_range_id]
  rw [hneg]

/-- The termwise identity of Koornwinder–Swarttouw, Proposition A.1, for `k ≤ n`. -/
theorem term_identity {q a b x : R} (hq : IsUnit q) {n k : ℕ} (hk : k ≤ n) :
    qPoch (Ring.inverse q ^ n) q k * qPoch (q ^ (n + 1) * (a * b)) q k * (q ^ n * x) ^ k
      = ((-1) ^ k * q ^ (k * (k - 1) / 2) * x ^ k)
        * ∏ j ∈ range k, ((1 - q ^ (n - j)) * (1 - q ^ (n + 1 + j) * (a * b))) := by
  have h := qPoch_inv_pow_mul (q := q) hq hk
  have h2 : qPoch (q ^ (n + 1) * (a * b)) q k
      = ∏ j ∈ range k, (1 - q ^ (n + 1 + j) * (a * b)) := by
    refine prod_congr rfl fun j _ => ?_
    rw [pow_add]; ring
  rw [prod_mul_distrib, h2, mul_pow]
  calc qPoch (Ring.inverse q ^ n) q k * (∏ j ∈ range k, (1 - q ^ (n + 1 + j) * (a * b))) *
        ((q ^ n) ^ k * x ^ k)
      = (qPoch (Ring.inverse q ^ n) q k * (q ^ n) ^ k) *
        (∏ j ∈ range k, (1 - q ^ (n + 1 + j) * (a * b))) * x ^ k := by ring
    _ = _ := by rw [h]; ring

/-- The `₂φ₁` side terminates: `(q⁻ⁿ; q)ₖ = 0` for `k > n`. -/
theorem qPoch_inv_pow_eq_zero {q : R} (hq : IsUnit q) {n k : ℕ} (hk : n < k) :
    qPoch (Ring.inverse q ^ n) q k = 0 := by
  rw [qPoch]
  apply Finset.prod_eq_zero (mem_range.mpr hk)
  rw [← mul_pow, Ring.inverse_mul_cancel q hq, one_pow, sub_self]

/-- `(0; q)ₖ = 1`. -/
theorem qPoch_zero_left (q : R) (k : ℕ) : qPoch 0 q k = 1 := by simp [qPoch]

/-- One more factor of `(a; q)ₖ`. -/
theorem qPoch_succ (a q : R) (k : ℕ) : qPoch a q (k + 1) = qPoch a q k * (1 - a * q ^ k) := by
  simp [qPoch, prod_range_succ]

/-- The coefficient of `xᵏ` in `₁φ₁(0; qa; q, x)`. -/
noncomputable def coeff (q a : R) (k : ℕ) : R :=
  Ring.inverse (qPoch (q * a) q k * qPoch q q k) * ((-1) ^ k * q ^ (k * (k - 1) / 2))

/-- The factor by which the `k`-th terms of the two series differ; it vanishes for `k > n`. -/
def ratio (q c : R) (n k : ℕ) : R :=
  if k ≤ n then ∏ j ∈ range k, ((1 - q ^ (n - j)) * (1 - q ^ (n + 1 + j) * c)) else 0

/-- The `k`-th term of the `₂φ₁` series is the `k`-th term of the `₁φ₁` series times `ratio`, for
every `k`. -/
theorem term_eq {q a b x : R} (hq : IsUnit q) (n k : ℕ) :
    qPoch (Ring.inverse q ^ n) q k * qPoch (q ^ (n + 1) * (a * b)) q k
        * Ring.inverse (qPoch (q * a) q k * qPoch q q k) * (q ^ n * x) ^ k
      = coeff q a k * ratio q (a * b) n k * x ^ k := by
  unfold coeff ratio
  split_ifs with h
  · linear_combination (Ring.inverse (qPoch (q * a) q k * qPoch q q k)) *
      term_identity (a := a) (b := b) (x := x) hq h
  · rw [qPoch_inv_pow_eq_zero hq (not_le.mp h)]; ring

/-- `(k+1)k/2 = k(k-1)/2 + k`. -/
theorem tri_succ (k : ℕ) : (k + 1) * (k + 1 - 1) / 2 = k * (k - 1) / 2 + k := by
  rw [← sum_range_id, ← sum_range_id, sum_range_succ]

/-- The step from one coefficient to the next. -/
theorem coeff_succ (q a : R) (k : ℕ) :
    coeff q a (k + 1) = coeff q a k * (-(q ^ k) *
      (Ring.inverse (1 - q * a * q ^ k) * Ring.inverse (1 - q * q ^ k))) := by
  unfold coeff
  rw [tri_succ, qPoch_succ, qPoch_succ, show qPoch (q * a) q k * (1 - q * a * q ^ k) *
    (qPoch q q k * (1 - q * q ^ k)) = (qPoch (q * a) q k * qPoch q q k) *
      ((1 - q * a * q ^ k) * (1 - q * q ^ k)) by ring, Ring.mul_inverse_rev, Ring.mul_inverse_rev,
      pow_add, pow_succ]
  ring

end QOU.SpecialFunctions.QMehlerHeine
