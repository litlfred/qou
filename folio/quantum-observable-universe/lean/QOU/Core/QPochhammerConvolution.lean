import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Algebra.Group.AddChar
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.LinearCombination
import QOU.Core.QGammaTower
import QOU.Core.QPochhammerThetaTerm

/-!
# QOU.Core.QPochhammerConvolution — convolutions of inverse `q`-factorials and exponent bookkeeping

Algebraic part of the proof of the connection formula of Garoufalidis–Wheeler, Theorem 1.7(a)
(`QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection`). Nothing here uses a limit:

* the coefficients `Σ_{a+b=k} 1/((q;q)_a (q;q)_b)` of the figure-eight solution at `t = 0`,
  written on the antidiagonal, and the coefficients of the Borel transform of the solution at
  `t = ∞`, written in a fourth root `r` of `q`;
* triangular exponents of `(r²)^{k(k+1)/2}` and `(r⁴)^{k(k+1)/2}` as powers of `r`;
* an additive character at `τ`, `τ/2`, `-τ` as powers of its value at `τ/4`.

-- Ref: [garoufalidis-wheeler-modular] §1.4, Theorem 1.7(a) and Appendix A, eqs. (203)–(204).
-/

set_option autoImplicit false

namespace QOU.Core.QPochhammerConvolution

open Finset QOU.Core.QGammaTower QOU.Core.QPochhammerThetaTerm

section Ring

variable {R : Type*} [CommRing R]

/-- `(q;q)_{k+1} = (q;q)_k (1 − q^{k+1})`. -/
theorem qPoch_succ (q : R) (k : ℕ) : qPoch q (k + 1) = qPoch q k * (1 - q ^ (k + 1)) := by
  unfold qPoch; rw [prod_range_succ]

/-- `∏_{i<k} (1 − q·qⁱ) = (q;q)_k`. -/
theorem prod_one_sub_mul_pow (q : R) (k : ℕ) : ∏ i ∈ range k, (1 - q * q ^ i) = qPoch q k := by
  unfold qPoch; exact prod_congr rfl fun i _ => by rw [pow_succ']

end Ring

section Field

variable {K : Type*} [Field K]

/-- `Σ_{l ≤ k} 1/((q;q)_l (q;q)_{k−l})` as a sum over the antidiagonal of `k`. -/
theorem sum_range_inv_eq_antidiagonal (q : K) (k : ℕ) :
    ∑ l ∈ range (k + 1), 1 / ((∏ i ∈ range l, (1 - q * q ^ i)) * ∏ i ∈ range (k - l), (1 - q * q ^ i)) =
      ∑ x ∈ antidiagonal k, (qPoch q x.1)⁻¹ * (qPoch q x.2)⁻¹ := by
  rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => (qPoch q a)⁻¹ * (qPoch q b)⁻¹)]
  exact sum_congr rfl fun i _ => by
    rw [prod_one_sub_mul_pow, prod_one_sub_mul_pow, one_div, mul_inv]

/-- One more term of `Σ_{j=1}^k (1 + qʲ)/(1 − qʲ)`. -/
theorem sum_Icc_ratio_succ (q : K) (k : ℕ) :
    ∑ j ∈ Icc 1 (k + 1), (1 + q ^ j) / (1 - q ^ j) =
      ∑ j ∈ Icc 1 k, (1 + q ^ j) / (1 - q ^ j) + (1 + q ^ (k + 1)) / (1 - q ^ (k + 1)) :=
  sum_Icc_succ_top (by omega) _

/-- `(r⁴)ⁿ = r^{4n}`. -/
theorem pow_four_zpow {r : K} (n : ℤ) : (r ^ 4) ^ n = r ^ (4 * n) := by
  rw [← zpow_natCast r 4, ← zpow_mul]; rfl

/-- `(r²)^{k(k+1)/2} = r^{k²+k}`. -/
theorem sq_zpow_tri {r : K} (k : ℤ) : (r ^ 2) ^ tri k = r ^ (k ^ 2 + k) := by
  have := two_mul_tri k
  rw [← zpow_natCast r 2, ← zpow_mul]; congr 1; push_cast; linarith

/-- `(r⁴)^{k(k+1)/2} = r^{2k²+2k}`. -/
theorem pow_four_zpow_tri {r : K} (k : ℤ) : (r ^ 4) ^ tri k = r ^ (2 * k ^ 2 + 2 * k) := by
  have := two_mul_tri k
  rw [← zpow_natCast r 4, ← zpow_mul]; congr 1; push_cast; linarith

/-- The same for a natural exponent. -/
theorem pow_four_pow_tri {r : K} (k : ℕ) :
    (r ^ 4) ^ (k * (k + 1) / 2) = r ^ (2 * (k : ℤ) ^ 2 + 2 * k) := by
  rw [← pow_four_zpow_tri, tri_natCast, zpow_natCast]

/-- The theta summand at the base `r⁴`. -/
theorem theta_summand_pow_four (r x : K) (k : ℤ) :
    (-1) ^ k * (r ^ 4) ^ tri k * x ^ k = (-1) ^ k * r ^ (2 * k ^ 2 + 2 * k) * x ^ k := by
  rw [pow_four_zpow_tri]

/-- `ψ(x)ⁿ = ψ(nx)` for an additive character of a field. -/
theorem addChar_pow {L : Type*} [Field L] (ψ : AddChar L K) (x : L) (n : ℕ) :
    ψ x ^ n = ψ (n * x) := by
  rw [← nsmul_eq_mul, AddChar.map_nsmul_eq_pow]

/-- `ψ(τ) = ψ(τ/4)⁴`. -/
theorem addChar_eq_quarter_pow {L : Type*} [Field L] [CharZero L] (ψ : AddChar L K) (τ : L) :
    ψ τ = ψ (τ / 4) ^ 4 := by
  rw [addChar_pow, Nat.cast_ofNat, mul_div_cancel₀ τ (by norm_num : (4 : L) ≠ 0)]

/-- `ψ(τ/2) = ψ(τ/4)²`. -/
theorem addChar_half_eq_quarter_sq {L : Type*} [Field L] [CharZero L] (ψ : AddChar L K) (τ : L) :
    ψ (τ / 2) = ψ (τ / 4) ^ 2 := by
  rw [addChar_pow]; congr 1; push_cast; ring

/-- The coefficients (203) of the Borel transform, for `q = ψ(τ)`, in the fourth root
`r = ψ(τ/4)` of `q`: a convolution of inverse `q`-factorials weighted by `r^{-4ab}`. -/
theorem borel_coeff_eq_convolution {L : Type*} [Field L] [CharZero L] (ψ : AddChar L K) (τ : L)
    (k : ℕ) :
    ∑ l ∈ range (k + 1), (-1) ^ k * ψ (τ * ((k : L) * (k + 1) / 4 + (l : L) ^ 2 - l * k)) /
        ((∏ i ∈ range l, (1 - ψ τ * ψ τ ^ i)) * ∏ i ∈ range (k - l), (1 - ψ τ * ψ τ ^ i)) =
      (-1) ^ k * ψ (τ / 4) ^ (k ^ 2 + k) * ∑ x ∈ antidiagonal k, (ψ (τ / 4) ^ (4 * x.1 * x.2))⁻¹ *
        ((qPoch (ψ (τ / 4) ^ 4) x.1)⁻¹ * (qPoch (ψ (τ / 4) ^ 4) x.2)⁻¹) := by
  rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => (ψ (τ / 4) ^ (4 * a * b))⁻¹ *
    ((qPoch (ψ (τ / 4) ^ 4) a)⁻¹ * (qPoch (ψ (τ / 4) ^ 4) b)⁻¹)), mul_sum]
  refine sum_congr rfl fun l hl => ?_
  have hl' : l ≤ k := Nat.lt_succ_iff.1 (mem_range.1 hl)
  have h : ψ (τ * ((k : L) * (k + 1) / 4 + (l : L) ^ 2 - l * k)) =
      ψ (τ / 4) ^ (k ^ 2 + k) * (ψ (τ / 4) ^ (4 * l * (k - l)))⁻¹ := by
    rw [addChar_pow, addChar_pow, ← AddChar.map_neg_eq_inv, ← AddChar.map_add_eq_mul]
    congr 1; push_cast [Nat.cast_sub hl']; ring
  rw [h, prod_one_sub_mul_pow, prod_one_sub_mul_pow, ← addChar_eq_quarter_pow, div_eq_mul_inv,
    mul_inv]
  ring

end Field

end QOU.Core.QPochhammerConvolution
