import MathlibExt.HolonomyBraiding.Crossing
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Algebra.Polynomial.BigOperators

/-!
# Sums of cyclic quantum dilogarithms over a period

The products and sums over `ℤ/N` which are needed for the inverse of the `R`-matrix.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.HolonomyBraiding

variable {R : Type*} [CommRing R] {N : ℕ} [NeZero N] {ψ : AddChar (ZMod N) Rˣ}

omit [NeZero N] in
theorem psi_pow_card (k : ZMod N) : ψ k ^ N = 1 := by
  rw [← AddChar.map_nsmul_eq_pow, nsmul_eq_mul, ZMod.natCast_self, zero_mul,
    AddChar.map_zero_eq_one]

/-- The product `Π_k (X - ω ^ k) = X ^ N - 1`. -/
theorem prod_X_sub (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R))) :
    ∏ k : ZMod N, (Polynomial.X - Polynomial.C (ψ k : R)) = Polynomial.X ^ N - 1 := by
  nontriviality R
  have hN : N ≠ 0 := NeZero.ne N
  have hdvd : ∏ k : ZMod N, (Polynomial.X - Polynomial.C (ψ k : R)) ∣ Polynomial.X ^ N - 1 := by
    refine Finset.prod_dvd_of_coprime (fun a _ b _ hab => ?_) fun k _ => ?_
    · refine Polynomial.isCoprime_X_sub_C_of_isUnit_sub ?_
      have h := (hψ (b - a) (sub_ne_zero.2 hab.symm)).mul (ψ a).isUnit
      rwa [sub_mul, one_mul, ← Units.val_mul, ← AddChar.map_add_eq_mul, sub_add_cancel] at h
    · rw [Polynomial.dvd_iff_isRoot]
      simp [← Units.val_pow_eq_pow_val, psi_pow_card]
  have hm : (∏ k : ZMod N, (Polynomial.X - Polynomial.C (ψ k : R))).Monic :=
    Polynomial.monic_prod_of_monic _ _ fun k _ => Polynomial.monic_X_sub_C _
  have hm' : (Polynomial.X ^ N - 1 : Polynomial R).Monic := by
    simpa using Polynomial.monic_X_pow_sub_C (1 : R) hN
  refine (Polynomial.eq_of_monic_of_dvd_of_natDegree_le hm hm' hdvd ?_).symm
  rw [Polynomial.natDegree_prod_of_monic _ _ fun k _ => Polynomial.monic_X_sub_C _]
  have : (Polynomial.X ^ N - 1 : Polynomial R).natDegree = N := by
    simpa using Polynomial.natDegree_X_pow_sub_C (n := N) (r := (1 : R))
  simp [this, ZMod.card]

/-- The product `Π_k (1 - z ω ^ k) = 1 - z ^ N`. -/
theorem prod_one_sub (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R))) (z : Rˣ) :
    ∏ k : ZMod N, (1 - (z : R) * ψ k) = 1 - (z : R) ^ N := by
  have h := congrArg (Polynomial.eval ((z⁻¹ : Rˣ) : R)) (prod_X_sub hψ)
  simp only [Polynomial.eval_prod, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C,
    Polynomial.eval_pow, Polynomial.eval_one] at h
  have h1 : ∀ k : ZMod N, (1 - (z : R) * ψ k) = z * ((z⁻¹ : Rˣ) - ψ k) := fun k => by
    rw [mul_sub, Units.mul_inv]
  rw [prod_congr rfl fun k _ => h1 k, prod_mul_distrib, h, prod_const, card_univ, ZMod.card,
    mul_sub, ← mul_pow, Units.mul_inv, one_pow, mul_one]

/-- The relation between the two parameters of a cyclic quantum dilogarithm. -/
theorem IsDilog.pow_mul (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R))) {z w : Rˣ}
    {L : ZMod N → Rˣ} (hL : IsDilog ψ z w L) : (w : R) ^ N * (1 - (z : R) ^ N) = 1 := by
  have h1 : ∏ k, (L (k - 1) : R) = ∏ k, (L k : R) :=
    Fintype.prod_equiv (Equiv.subRight 1) _ _ fun _ => rfl
  rw [prod_congr rfl fun k _ => hL k, prod_mul_distrib, prod_mul_distrib, prod_one_sub hψ,
    prod_const, card_univ, ZMod.card, ← Units.coe_prod] at h1
  rw [← Units.mul_right_inj (∏ k, L k), mul_one]
  exact h1

theorem sum_psi (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R))) {j : ZMod N} (hj : j ≠ 0) :
    ∑ k, (ψ (j * k) : R) = 0 := by
  have h1 : ∑ k, (ψ (j * (k + 1)) : R) = ∑ k, (ψ (j * k) : R) :=
    Fintype.sum_equiv (Equiv.addRight 1) _ _ fun _ => rfl
  simp only [mul_add, mul_one, AddChar.map_add_eq_mul, Units.val_mul, ← sum_mul] at h1
  refine (hψ j hj).mul_left_eq_zero.1 ?_
  linear_combination -h1

/-- The sum over a period at coinciding indices. -/
theorem IsDilog.sum_diag (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R))) {z w : Rˣ}
    {L : ZMod N → Rˣ} (hL : IsDilog ψ z w L) :
    ∑ k, ((ψ k * (L k / L (k - 1)) : Rˣ) : R) = N * ((z * w) ^ (N - 1) : Rˣ) := by
  have hN : N - 1 + 1 = N := Nat.succ_pred_eq_of_pos (NeZero.pos N)
  have h0 := hL.pow_mul hψ
  have h1 : ∀ k, ((ψ k * (L k / L (k - 1)) : Rˣ) : R) * (w * (1 - (z : R) ^ N)) =
      ∑ j ∈ range N, (z : R) ^ j * ψ ((j + 1 : ℕ) * k) := fun k => by
    have h2 : ((L k / L (k - 1) : Rˣ) : R) * (w * (1 - z * ψ k)) = 1 := by
      rw [div_eq_mul_inv, Units.val_mul, mul_right_comm, ← hL k, Units.mul_inv]
    have h3 : (∑ j ∈ range N, ((z : R) * ψ k) ^ j) * (1 - z * ψ k) = 1 - (z : R) ^ N := by
      have := geom_sum_mul_neg ((z : R) * ψ k) N
      rwa [mul_pow, ← Units.val_pow_eq_pow_val (ψ k), psi_pow_card, Units.val_one, mul_one] at this
    have h4 : ∀ j : ℕ, (z : R) ^ j * ψ ((j + 1 : ℕ) * k) = ψ k * ((z : R) * ψ k) ^ j := fun j => by
      rw [← nsmul_eq_mul, AddChar.map_nsmul_eq_pow, Units.val_pow_eq_pow_val]; ring
    rw [sum_congr rfl fun j _ => h4 j, ← mul_sum, ← h3, Units.val_mul]
    linear_combination (ψ k * ∑ j ∈ range N, ((z : R) * ψ k) ^ j) * h2
  have h5 : (∑ k, ((ψ k * (L k / L (k - 1)) : Rˣ) : R)) * (w * (1 - (z : R) ^ N)) =
      N * (z : R) ^ (N - 1) := by
    rw [sum_mul, sum_congr rfl fun k _ => h1 k, sum_comm,
      sum_eq_single_of_mem (N - 1) (mem_range.2 (by omega)) fun j hj hj' => ?_]
    · simp [hN, ZMod.card, mul_comm]
    · rw [← mul_sum, sum_psi hψ, mul_zero]
      rw [Ne, ZMod.natCast_eq_zero_iff]
      exact Nat.not_dvd_of_pos_of_lt (Nat.succ_pos _) (by have := mem_range.1 hj; omega)
  have h6 : (w : R) ^ (N - 1) * w = w ^ N := by rw [← pow_succ, hN]
  rw [Units.val_pow_eq_pow_val, Units.val_mul, mul_pow]
  linear_combination (w : R) ^ (N - 1) * h5 -
    (∑ k, ((ψ k * (L k / L (k - 1)) : Rˣ) : R)) * (h0 + (1 - (z : R) ^ N) * h6)

/-- The sum over a period vanishes at distinct indices. -/
theorem IsDilog.sum_off (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R))) {z w : Rˣ}
    {L : ZMod N → Rˣ} (hL : IsDilog ψ z w L) {a b : ZMod N} (hab : a ≠ b) :
    ∑ k, ((ψ k * (L (k - a) / L (k - b - 1)) : Rˣ) : R) = 0 := by
  -- the summand is a difference
  have key : ∀ k : ZMod N, ((z * w * ψ (-a) : Rˣ) : R) * (1 - (ψ (a - b) : R)) *
      ((ψ k * (L (k - a) / L (k - b - 1)) : Rˣ) : R) =
        (L (k - a) / L (k - b) : Rˣ) - (L (k - 1 - a) / L (k - 1 - b) : Rˣ) := fun k => by
    have h1 := hL (k - a)
    have h2 := unit_rel _ _ _ (hL (k - b))
    have h3 : (ψ (k - a) : R) = ψ k * ψ (-a) := by
      rw [← Units.val_mul, ← AddChar.map_add_eq_mul, sub_eq_add_neg]
    have h4 : (ψ (k - b) : R) = ψ k * ψ (-a) * ψ (a - b) := by
      rw [← Units.val_mul, ← Units.val_mul, ← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul]
      congr 2; ring
    rw [show k - 1 - a = k - a - 1 by ring, show k - 1 - b = k - b - 1 by ring]
    simp only [div_eq_mul_inv, Units.val_mul]
    rw [h1, h2, h3, h4]; ring
  have h1 : ∑ k, ((L (k - 1 - a) / L (k - 1 - b) : Rˣ) : R) =
      ∑ k, ((L (k - a) / L (k - b) : Rˣ) : R) :=
    Fintype.sum_equiv (Equiv.subRight 1) _ _ fun _ => rfl
  have hu := (z * w * ψ (-a)).isUnit.mul (hψ (a - b) (sub_ne_zero.2 hab))
  refine hu.mul_left_eq_zero.1 ?_
  rw [mul_comm, mul_sum, sum_congr rfl fun k _ => key k, sum_sub_distrib, h1, sub_self]

end MathlibExt.HolonomyBraiding
