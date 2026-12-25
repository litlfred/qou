/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.StdBasis

set_option autoImplicit false

/-!
# Entries of endomorphisms of `Rⁿ`, and Cramer's rule

For an endomorphism of `Rⁿ` over a commutative ring `R`: its entries in the standard basis, the
endomorphism with given entries, scaling of the coordinates, products in terms of entries, and
`Module.End.entry_inverse`: the entries of the inverse are quotients of determinants, with a
column replaced by a basis vector.
-/

namespace Module.End

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The entries of an endomorphism of `Rⁿ` in the standard basis. -/
def entry (M : Module.End R (Fin n → R)) (i j : Fin n) : R := M (Pi.single j 1) i

/-- The endomorphism of `Rⁿ` with given entries. -/
def ofEntries (f : Fin n → Fin n → R) : Module.End R (Fin n → R) where
  toFun v i := ∑ j, f i j * v j
  map_add' v w := by funext i; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c v := by funext i; simp [Finset.mul_sum, mul_left_comm]

/-- The endomorphism that scales the `i`-th coordinate by `d i`. -/
def scale (d : Fin n → R) : Module.End R (Fin n → R) where
  toFun v i := d i * v i
  map_add' v w := by funext i; simp [mul_add]
  map_smul' c v := by funext i; simp [mul_left_comm]

theorem ofEntries_apply (f : Fin n → Fin n → R) (v : Fin n → R) (i : Fin n) : ofEntries f v i = ∑ j, f i j * v j := rfl

theorem scale_apply (d v : Fin n → R) (i : Fin n) : scale d v i = d i * v i := rfl

theorem entry_ofEntries (f : Fin n → Fin n → R) (i j : Fin n) : entry (ofEntries f) i j = f i j := by
  simp [entry, ofEntries_apply, Pi.single_apply]

theorem apply_eq_sum (M : Module.End R (Fin n → R)) (v : Fin n → R) (i : Fin n) : M v i = ∑ j, entry M i j * v j := by
  have h : v = ∑ j, v j • (Pi.single j (1 : R) : Fin n → R) := by
    funext k; simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [h, map_sum, Finset.sum_apply]
  exact Finset.sum_congr rfl fun j _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, entry]

theorem ext_entry {M N : Module.End R (Fin n → R)} (h : ∀ i j, entry M i j = entry N i j) : M = N :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem entry_mul (M N : Module.End R (Fin n → R)) (i j : Fin n) : entry (M * N) i j = ∑ k, entry M i k * entry N k j := by
  rw [entry, Module.End.mul_apply, apply_eq_sum]; rfl

theorem entry_mul_scale (M : Module.End R (Fin n → R)) (d : Fin n → R) (i j : Fin n) : entry (M * scale d) i j = entry M i j * d j := by
  rw [entry, Module.End.mul_apply, apply_eq_sum, Finset.sum_eq_single j]
  · simp [scale_apply]
  · intro k _ hk; simp [scale_apply, hk]
  · simp

theorem entry_scale_mul (M : Module.End R (Fin n → R)) (d : Fin n → R) (i j : Fin n) : entry (scale d * M) i j = d i * entry M i j := rfl

theorem scale_mul (d d' : Fin n → R) : (scale d * scale d' : Module.End R (Fin n → R)) = scale fun i => d i * d' i :=
  LinearMap.ext fun v => funext fun i => (mul_assoc _ _ _).symm

theorem scale_one : (scale fun _ => 1 : Module.End R (Fin n → R)) = 1 := LinearMap.ext fun v => funext fun i => one_mul _

/-- The columns of an endomorphism of `Rⁿ`. -/
def cols (M : Module.End R (Fin n → R)) (j : Fin n) : Fin n → R := M (Pi.single j 1)

/-- The determinant form of the standard basis. -/
noncomputable def detForm (R : Type*) [CommRing R] (n : ℕ) : (Fin n → R) [⋀^Fin n]→ₗ[R] R := (Pi.basisFun R (Fin n)).det

theorem detForm_cols (M : Module.End R (Fin n → R)) : detForm R n (cols M) = LinearMap.det M := by
  have h := (Pi.basisFun R (Fin n)).det_comp M (Pi.basisFun R (Fin n))
  rw [Module.Basis.det_self, mul_one] at h
  rw [← h, detForm]; congr 1; funext j; simp [cols]

/-- The determinant form is a sum of monomials in the coordinates. -/
theorem detForm_eq_sum (R : Type*) [CommRing R] (n : ℕ) : ∃ c : (Fin n → Fin n) → R, ∀ v : Fin n → Fin n → R, detForm R n v = ∑ r, c r * ∏ j, v j (r j) := by
  refine ⟨fun r => detForm R n fun j => Pi.single (r j) 1, fun v => ?_⟩
  have h : v = fun j => ∑ i, v j i • (Pi.single i (1 : R) : Fin n → R) := by
    funext j k; simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [h]
  have h1 := (detForm R n).toMultilinearMap.map_sum fun j i => v j i • (Pi.single i (1 : R) : Fin n → R)
  refine h1.trans (Finset.sum_congr rfl fun r _ => ?_)
  have h2 := (detForm R n).toMultilinearMap.map_smul_univ (fun j => v j (r j)) fun j => (Pi.single (r j) (1 : R) : Fin n → R)
  exact h2.trans (mul_comm _ _)

/-- **Cramer's rule** for an endomorphism of `Rⁿ` over any commutative ring. -/
theorem entry_inverse (M : Module.End R (Fin n → R)) (i j : Fin n) :
    entry (Ring.inverse M) i j = Ring.inverse (LinearMap.det M) * detForm R n (Function.update (cols M) i (Pi.single j 1)) := by
  by_cases hM : IsUnit M
  · have hd : IsUnit (LinearMap.det M) := hM.map (LinearMap.det : Module.End R (Fin n → R) →* R)
    have h1 : (Pi.single j 1 : Fin n → R) = ∑ k, entry (Ring.inverse M) k j • cols M k := by
      have h2 := LinearMap.congr_fun (Ring.mul_inverse_cancel M hM) (Pi.single j 1)
      rw [Module.End.mul_apply, Module.End.one_apply] at h2
      rw [← h2]
      funext l
      rw [apply_eq_sum, Finset.sum_apply]
      exact Finset.sum_congr rfl fun k _ => mul_comm _ _
    conv_rhs => rw [h1]
    rw [AlternatingMap.map_update_sum, Finset.sum_eq_single i]
    · rw [AlternatingMap.map_update_smul, Function.update_eq_self, detForm_cols, smul_eq_mul, mul_left_comm, Ring.inverse_mul_cancel _ hd, mul_one]
    · intro k _ hk
      rw [AlternatingMap.map_update_smul, AlternatingMap.map_update_self _ _ hk.symm, smul_zero]
    · simp
  · have hd : ¬ IsUnit (LinearMap.det M) := fun h => hM ((LinearMap.isUnit_iff_isUnit_det M).2 h)
    rw [Ring.inverse_non_unit _ hM, Ring.inverse_non_unit _ hd, zero_mul]; rfl

theorem IsUnit.of_mul_eq_one (a := {M) N : Module.End R (Fin n → R)} (h : M * N = 1) : IsUnit M :=
  (LinearMap.isUnit_iff_isUnit_det M).2 (isUnit_iff_exists_inv.2 ⟨LinearMap.det N, by rw [← map_mul, h, map_one]⟩)

theorem inverse_eq_of_mul_eq_one {M N : Module.End R (Fin n → R)} (h : M * N = 1) : Ring.inverse M = N := by
  rw [← mul_one (Ring.inverse M), ← h, Ring.inverse_mul_cancel_left _ _ (isUnit_of_mul_eq_one h)]

theorem inverse_mul_rev {M N : Module.End R (Fin n → R)} (hM : IsUnit M) (hN : IsUnit N) : Ring.inverse (M * N) = Ring.inverse N * Ring.inverse M :=
  inverse_eq_of_mul_eq_one (by rw [mul_assoc, ← mul_assoc N, Ring.mul_inverse_cancel _ hN, one_mul, Ring.mul_inverse_cancel _ hM])

end Module.End
