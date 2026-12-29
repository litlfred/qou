import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# The canonical tensor of a bilinear form

Let `B` be a symmetric bilinear form on a module `M`, and let `z, z'` be finite families with
`∑ B(x, zᵢ) z'ᵢ = x` and `∑ B(x, z'ᵢ) zᵢ = x` for all `x`.  Then the tensor `∑ zᵢ ⊗ z'ᵢ` does not
depend on the choice of the families.  In particular it is fixed by all isometries of `B`.  For the
trace form of an algebra this is the Casimir tensor, and the isometries are the conjugations by
units.

* `InvariantTensor.sum_tmul_eq`: independence of the families.
* `InvariantTensor.map_sum_tmul`: invariance under isometries.
-/

namespace MathlibExt.InvariantTensor

open scoped TensorProduct

variable {R M ι κ : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Fintype ι] [Fintype κ]
  {B : LinearMap.BilinForm R M} {z z' : ι → M} {w w' : κ → M}

/-- **The canonical tensor does not depend on the dual families.** -/
theorem sum_tmul_eq (hB : ∀ x y, B x y = B y x) (hz : ∀ x, ∑ i, B x (z' i) • z i = x)
    (hw : ∀ x, ∑ j, B x (w j) • w' j = x) :
    ∑ i, z i ⊗ₜ[R] z' i = ∑ j, w j ⊗ₜ[R] w' j := by
  have h₁ (i : ι) : z i ⊗ₜ[R] z' i = ∑ j, (B (w j) (z' i) • z i) ⊗ₜ[R] w' j := by
    conv_lhs => rw [← hw (z' i)]
    rw [TensorProduct.tmul_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [TensorProduct.tmul_smul, hB, TensorProduct.smul_tmul']
  rw [Finset.sum_congr rfl fun i _ => h₁ i, Finset.sum_comm]
  exact Finset.sum_congr rfl fun j _ => by rw [← TensorProduct.sum_tmul, hz]

/-- **The canonical tensor is fixed by the isometries of the form.** -/
theorem map_sum_tmul (hB : ∀ x y, B x y = B y x) (hz : ∀ x, ∑ i, B x (z' i) • z i = x)
    (hz' : ∀ x, ∑ i, B x (z i) • z' i = x) (f : M ≃ₗ[R] M) (hf : ∀ x y, B (f x) (f y) = B x y) :
    TensorProduct.map (f : M →ₗ[R] M) (f : M →ₗ[R] M) (∑ i, z i ⊗ₜ[R] z' i) =
      ∑ i, z i ⊗ₜ[R] z' i := by
  rw [map_sum]
  refine sum_tmul_eq (z := fun i => f (z i)) (z' := fun i => f (z' i)) hB (fun x => ?_) hz'
  obtain ⟨y, rfl⟩ := f.surjective x
  simp only [hf, ← map_smul, ← map_sum, hz]

end MathlibExt.InvariantTensor
