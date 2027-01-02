import QOU.Nuclear.JimboEveryNEveryItem
import Mathlib.Tactic.LinearCombination
set_option autoImplicit false
/-!
# The projections of the Casimir polynomial and the highest weights
An element `x` of the algebra of operators stands for its columns, so `E x = 0` says that every column is a highest weight vector.
-/
namespace QOU.Nuclear.JimboEveryN
open Finset Polynomial QOU.Nuclear.TwoRowSpinDuality
universe u

theorem aeval_mul_of_eigen {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {C x : A} {v : R} (h : C * x = v • x) (P : R[X]) :
    aeval C P * x = P.eval v • x := by
  induction P using Polynomial.induction_on' with
  | add P Q hP hQ => rw [map_add, add_mul, hP, hQ, eval_add, add_smul]
  | monomial n a =>
    have hn : ∀ n : ℕ, C ^ n * x = v ^ n • x := fun n => by
      induction n with
      | zero => simp
      | succ n ih => rw [pow_succ, mul_assoc, h, mul_smul_comm, ih, smul_smul, pow_succ, mul_comm]
    rw [aeval_monomial, eval_monomial, mul_assoc, hn, mul_smul_comm, ← Algebra.smul_def, smul_smul, mul_comm]

/-- **Highest weights.** In the setting of `casimir_polynomial_every_item`:
1. `J` generates `C`: `C = q^{1-n} ((q² - 1) J + 1 + q⁻²)`.
2. Let `E x = 0` and `K x = q^{n-2k} x`, `K⁻¹ x = q^{-(n-2k)} x`. Then `p_k y = y` and `p_l y = 0`, `l ≠ k`, for every `y = Z x` with `Z`
   commuting with `C`, for instance `Z` a polynomial in `E, F, K, K⁻¹`. So `p_k` is the identity on the modules of highest weight
   `n - 2k`, and `0` on the others. -/
theorem highest_weight_every_item {R : Type u} [CommRing R] (q : Rˣ) (hg : ∀ a : ℤ, a ≠ 0 → IsUnit (((q ^ a : Rˣ) : R) - 1)) (n : ℕ)
    (p : Fin (n / 2 + 1) → (tower q n).A)
    (hp : ∀ k, p k = aeval (tower q n).ρ.cas (∏ l ∈ univ.erase k,
      (Polynomial.C (Ring.inverse ((casPts q n k : R) - casPts q n l)) * (X - Polynomial.C (casPts q n l : R))))) :
    (tower q n).ρ.cas = qp q (1 - (n : ℤ)) • ((qp q 2 - 1 : R) • jmJ q n + (1 + qp q (-2) : R) • 1) ∧
    (∀ Z ∈ Algebra.adjoin R {(tower q n).ρ.E, (tower q n).ρ.F, (tower q n).ρ.K, (tower q n).ρ.Ki},
      Z * (tower q n).ρ.cas = (tower q n).ρ.cas * Z) ∧
    ∀ (k : Fin (n / 2 + 1)) (x Z : (tower q n).A), (tower q n).ρ.E * x = 0 → (tower q n).ρ.K * x = qp q ((n : ℤ) - 2 * (k : ℕ)) • x →
      (tower q n).ρ.Ki * x = qp q (-((n : ℤ) - 2 * (k : ℕ))) • x → Z * (tower q n).ρ.cas = (tower q n).ρ.cas * Z →
      ∀ l, p l * (Z * x) = if l = k then Z * x else 0 := by
  have hd := casPts_sub_isUnit (q := q) hg n
  have hEF := tower_EFrel (q := q) n
  refine ⟨?_, fun Z hZ => ?_, fun k x Z hE hK hKi hZ l => ?_⟩
  · rw [jm_casimir_every_n, smul_smul, ← qp_add]
    rw [show 1 - (n : ℤ) + ((n : ℤ) - 1) = 0 by ring, qp_zero, one_smul]
  · have hsub : Algebra.adjoin R {(tower q n).ρ.E, (tower q n).ρ.F, (tower q n).ρ.K, (tower q n).ρ.Ki} ≤
        Subalgebra.centralizer R {(tower q n).ρ.cas} := by
      refine Algebra.adjoin_le ?_
      rintro y (rfl | rfl | rfl | rfl) <;> refine Subalgebra.mem_centralizer_iff R |>.mpr ?_ <;> rintro z rfl
      · exact UqRep.cas_E _ hEF
      · exact UqRep.cas_F _ hEF
      · exact UqRep.cas_K _
      · exact UqRep.cas_Ki _
    exact (Subalgebra.mem_centralizer_iff R |>.mp (hsub hZ) _ rfl).symm
  · have hC : (tower q n).ρ.cas * x = (casPts q n k : R) • x := by
      rw [casPts_eq (q := q) n k, casZ]
      rw [UqRep.cas, add_mul, add_mul, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc, mul_assoc, hE, mul_zero, smul_zero, zero_add,
        hK, hKi, smul_smul, smul_smul, ← qp_add, ← qp_add, ← add_smul]
      congr 1
      simp only [qp]
      congr 3 <;> ring
    have hC' : (tower q n).ρ.cas * (Z * x) = (casPts q n k : R) • (Z * x) := by
      rw [← mul_assoc, ← hZ, mul_assoc, hC, mul_smul_comm]
    rw [hp, aeval_mul_of_eigen hC']
    split_ifs with h
    · subst h
      rw [eval_prod, prod_eq_one, one_smul]
      intro j hj
      rw [eval_mul, eval_C, eval_sub, eval_X, eval_C, Ring.inverse_mul_cancel _ (hd l j (ne_of_mem_erase hj).symm)]
    · rw [eval_prod, prod_eq_zero (mem_erase.mpr ⟨Ne.symm h, mem_univ k⟩), zero_smul]
      rw [eval_mul, eval_sub, eval_X, eval_C, eval_C, sub_self, mul_zero]
end QOU.Nuclear.JimboEveryN
