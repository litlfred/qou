import MathlibExt.PowerSeriesOperators
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic

/-!
# Power series of operators act on `k⟦X⟧ ⊗ V`

Let `V` be a finite free module over a commutative ring `k`.

* `coeffT n : k⟦X⟧ ⊗ V → V` is the coefficient of `Xⁿ`. An element with all coefficients `0` is `0` (`coeffT_ext`).
* **`formalAct`**: the action of `(End V)⟦X⟧` on `k⟦X⟧ ⊗ V`, a homomorphism of rings. It is characterised by `coeffT n (f (1 ⊗ v)) = f_n v` (`coeffT_formalAct`).

Base ring: any commutative ring `k`.
-/

set_option autoImplicit false

open scoped TensorProduct
open PowerSeries

namespace GenericSolution

variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V]

/-- The coefficient of `Xⁿ` in `k⟦X⟧ ⊗ V`. -/
noncomputable def coeffT (n : ℕ) : k⟦X⟧ ⊗[k] V →ₗ[k] V := TensorProduct.lid k V ∘ₗ TensorProduct.map (coeff n) LinearMap.id

theorem coeffT_tmul (n : ℕ) (p : k⟦X⟧) (v : V) : coeffT n (p ⊗ₜ[k] v) = coeff n p • v := by
  rw [coeffT, LinearMap.comp_apply, TensorProduct.map_tmul]; exact TensorProduct.lid_tmul _ _

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Module.Basis ι k V)

/-- The coordinates of `k⟦X⟧ ⊗ V`. -/
noncomputable def coordT : k⟦X⟧ ⊗[k] V ≃ₗ[k⟦X⟧] (ι → k⟦X⟧) := (b.baseChange k⟦X⟧).equivFun

omit [DecidableEq ι] in
theorem coordT_tmul (p : k⟦X⟧) (v : V) (i : ι) : coordT b (p ⊗ₜ[k] v) i = b.repr v i • p := by
  rw [coordT, Module.Basis.equivFun_apply, Module.Basis.baseChange_repr_tmul]

omit [DecidableEq ι] in
theorem coordT_coeff (n : ℕ) (z : k⟦X⟧ ⊗[k] V) (i : ι) : coeff n (coordT b z i) = b.repr (coeffT n z) i := by
  induction z using TensorProduct.induction_on with
  | zero => simp only [map_zero, Pi.zero_apply, Finsupp.coe_zero]
  | tmul p v => rw [coordT_tmul, coeffT_tmul, map_smul, map_smul, Finsupp.smul_apply, smul_eq_mul, smul_eq_mul, mul_comm]
  | add y z hy hz => rw [map_add, map_add, map_add, Pi.add_apply, map_add, hy, hz, Finsupp.add_apply]

/-- An operator on `V` in coordinates. -/
noncomputable def coordV : Module.End k V ≃ₐ[k] Module.End k (ι → k) := b.equivFun.conjAlgEquiv k

theorem ent_coordV (T : Module.End k V) (i j : ι) : ent (coordV b T) i j = b.repr (T (b j)) i := by
  change b.equivFun (T (b.equivFun.symm (Pi.single j 1))) i = _
  rw [Module.Basis.equivFun_symm_apply, Finset.sum_eq_single j (fun l _ hl => by rw [Pi.single_eq_of_ne hl, zero_smul]) fun h => absurd (Finset.mem_univ _) h,
    Pi.single_eq_same, one_smul, Module.Basis.equivFun_apply]

/-- The action in a basis. -/
noncomputable def actB : (Module.End k V)⟦X⟧ →+* Module.End k⟦X⟧ (k⟦X⟧ ⊗[k] V) :=
  (((coordT b).symm.conjAlgEquiv k⟦X⟧ : Module.End k⟦X⟧ (ι → k⟦X⟧) ≃ₐ[k⟦X⟧] _) : Module.End k⟦X⟧ (ι → k⟦X⟧) →+* Module.End k⟦X⟧ (k⟦X⟧ ⊗[k] V)).comp
  { toFun := fun f => expand fun n => coordV b (coeff n f)
    map_one' := ext_ent fun i j => PowerSeries.ext fun n => by
      rw [ent_expand, coeff_mk, coeff_one, ent_one]
      split_ifs with h1 h2 h2 <;> simp [h1, h2, coeff_one, ent]
    map_mul' := fun f g => by
      rw [expand_mul]; refine congrArg expand (funext fun n => ?_)
      rw [coeff_mul, map_sum]; exact Finset.sum_congr rfl fun p _ => map_mul _ _ _
    map_zero' := ext_ent fun i j => PowerSeries.ext fun n => by
      rw [ent_expand, coeff_mk, map_zero, map_zero]; exact (map_zero (coeff n)).symm
    map_add' := fun f g => ext_ent fun i j => PowerSeries.ext fun n => by
      rw [ent_add, ent_expand, ent_expand, ent_expand, map_add, coeff_mk, coeff_mk, coeff_mk, map_add, map_add, ent_add] }

theorem coordT_actB (f : (Module.End k V)⟦X⟧) (z : k⟦X⟧ ⊗[k] V) : coordT b (actB b f z) = expand (fun n => coordV b (coeff n f)) (coordT b z) := by
  change coordT b ((coordT b).symm (_)) = _
  rw [LinearEquiv.apply_symm_apply]; rfl

theorem coeffT_actB (f : (Module.End k V)⟦X⟧) (n : ℕ) (v : V) : coeffT n (actB b f (1 ⊗ₜ[k] v)) = coeff n f v := by
  refine b.repr.injective (Finsupp.ext fun i => ?_)
  rw [← coordT_coeff, coordT_actB, apply_ent, map_sum]
  have h : ∀ j, coeff n (ent (expand fun n => coordV b (coeff n f)) i j * coordT b (1 ⊗ₜ[k] v) j) = b.repr v j * b.repr (coeff n f (b j)) i := fun j => by
    rw [coordT_tmul, mul_smul_comm, mul_one, map_smul, ent_expand, coeff_mk, ent_coordV, smul_eq_mul]
  rw [Finset.sum_congr rfl fun j _ => h j]
  conv_rhs => rw [← b.sum_repr v]
  rw [map_sum, map_sum, Finsupp.finset_sum_apply]
  exact Finset.sum_congr rfl fun j _ => by rw [map_smul, map_smul, Finsupp.smul_apply, smul_eq_mul]

omit [DecidableEq ι] in
include b in
theorem coeffT_ext {z w : k⟦X⟧ ⊗[k] V} (h : ∀ n, coeffT n z = coeffT n w) : z = w :=
  (coordT b).injective (funext fun i => PowerSeries.ext fun n => by rw [coordT_coeff, coordT_coeff, h])

section Coordinates

variable {F V : Type*} [CommRing F] [Nontrivial F] [AddCommGroup V] [Module F V] [Module.Free F V] [Module.Finite F V]

/-- **The action of `(End V)⟦X⟧` on `F⟦X⟧ ⊗ V`.** -/
noncomputable def formalAct : (Module.End F V)⟦X⟧ →+* Module.End F⟦X⟧ (F⟦X⟧ ⊗[F] V) := actB (Module.finBasis F V)

theorem coeffT_formalAct (f : (Module.End F V)⟦X⟧) (n : ℕ) (v : V) : coeffT n (formalAct f (1 ⊗ₜ[F] v)) = coeff n f v := coeffT_actB _ f n v

end Coordinates

end GenericSolution
