import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Tactic.FieldSimp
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
over any field. The analytic limit itself is cited, not formalised. At the substrate value
`q₀ > 1` the statement is applied with `p = q₀⁻¹`, which lies in `(0, 1)`.

-- Ref: [koornwinderswarttouw1992] https://arxiv.org/abs/1208.2521 (Prop. A.1)
-/

namespace QOU.SpecialFunctions.QMehlerHeine

open Finset

variable {R : Type*} [Field R]

/-- The finite q-Pochhammer symbol `(a; q)ₖ = ∏_{i<k} (1 - a qⁱ)`. -/
def qPoch (a q : R) (k : ℕ) : R := ∏ i ∈ range k, (1 - a * q ^ i)

/-- One factor of `(q⁻ⁿ; q)ₖ`, multiplied by `qⁿ`. -/
theorem factor_mul_pow {q : R} (hq : q ≠ 0) {n i : ℕ} (hi : i ≤ n) :
    (1 - q⁻¹ ^ n * q ^ i) * q ^ n = -(q ^ i) * (1 - q ^ (n - i)) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hi
  rw [Nat.add_sub_cancel_left, inv_pow, pow_add]
  field_simp
  ring

/-- `(q⁻ⁿ; q)ₖ · (qⁿ)ᵏ = (-1)ᵏ q^{k(k-1)/2} ∏_{j<k} (1 - q^{n-j})` for `k ≤ n`. -/
theorem qPoch_inv_pow_mul {q : R} (hq : q ≠ 0) {n k : ℕ} (hk : k ≤ n) :
    qPoch (q⁻¹ ^ n) q k * (q ^ n) ^ k
      = (-1) ^ k * q ^ (k * (k - 1) / 2) * ∏ j ∈ range k, (1 - q ^ (n - j)) := by
  have hprod : qPoch (q⁻¹ ^ n) q k * (q ^ n) ^ k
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
theorem term_identity {q a b x : R} (hq : q ≠ 0) {n k : ℕ} (hk : k ≤ n) :
    qPoch (q⁻¹ ^ n) q k * qPoch (q ^ (n + 1) * (a * b)) q k * (q ^ n * x) ^ k
      = ((-1) ^ k * q ^ (k * (k - 1) / 2) * x ^ k)
        * ∏ j ∈ range k, ((1 - q ^ (n - j)) * (1 - q ^ (n + 1 + j) * (a * b))) := by
  have h := qPoch_inv_pow_mul (q := q) hq hk
  have h2 : qPoch (q ^ (n + 1) * (a * b)) q k
      = ∏ j ∈ range k, (1 - q ^ (n + 1 + j) * (a * b)) := by
    refine prod_congr rfl fun j _ => ?_
    rw [pow_add]; ring
  rw [prod_mul_distrib, h2, mul_pow]
  calc qPoch (q⁻¹ ^ n) q k * (∏ j ∈ range k, (1 - q ^ (n + 1 + j) * (a * b))) *
        ((q ^ n) ^ k * x ^ k)
      = (qPoch (q⁻¹ ^ n) q k * (q ^ n) ^ k) *
        (∏ j ∈ range k, (1 - q ^ (n + 1 + j) * (a * b))) * x ^ k := by ring
    _ = _ := by rw [h]; ring

/-- The `₂φ₁` side terminates: `(q⁻ⁿ; q)ₖ = 0` for `k > n`. -/
theorem qPoch_inv_pow_eq_zero {q : R} (hq : q ≠ 0) {n k : ℕ} (hk : n < k) :
    qPoch (q⁻¹ ^ n) q k = 0 := by
  rw [qPoch]
  apply Finset.prod_eq_zero (mem_range.mpr hk)
  rw [inv_pow, inv_mul_cancel₀ (pow_ne_zero n hq), sub_self]

end QOU.SpecialFunctions.QMehlerHeine
