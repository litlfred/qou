import Mathlib.LinearAlgebra.Multilinear.Basic
import Mathlib.LinearAlgebra.Multilinear.Basis

/-!
# Multilinear maps given by their values on the tuples of basis vectors

Let `E` be a module with a finite basis over a commutative ring.  A family of elements of a module
`H` that is indexed by the `n`-tuples of basis vectors extends to a unique multilinear map from
`Eⁿ` to `H`.  The extension is compatible with linear maps of `H` and with submodules of `H`.

* `MultilinearValues.ext`: the multilinear map of a family of values.
* `MultilinearValues.ext_values`: each multilinear map is of this form.
-/

namespace MathlibExt.MultilinearValues

open Function

variable {R E H β : Type*} [CommRing R] [AddCommGroup E] [Module R E] [Fintype β]
  (b : Module.Basis β R E) {n : ℕ}

variable [AddCommGroup H] [Module R H]

/-- The multilinear map with given values on the tuples of basis vectors. -/
noncomputable def ext (F : (Fin n → β) → H) : MultilinearMap R (fun _ : Fin n => E) H :=
  ∑ x : Fin n → β, ((MultilinearMap.mkPiAlgebra R (Fin n) R).compLinearMap
    fun i => b.coord (x i)).smulRight (F x)

theorem ext_apply (F : (Fin n → β) → H) (v : Fin n → E) :
    ext b F v = ∑ x : Fin n → β, (∏ i, b.repr (v i) (x i)) • F x := by
  rw [ext, MultilinearMap.sum_apply]
  rfl

theorem ext_basis (F : (Fin n → β) → H) (x : Fin n → β) : ext b F (fun i => b (x i)) = F x := by
  rw [ext_apply, Finset.sum_eq_single x]
  · simp
  · intro y _ hy
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hy
    rw [Finset.prod_eq_zero (Finset.mem_univ i), zero_smul]
    rw [b.repr_self, Finsupp.single_eq_of_ne hi]
  · exact fun h => (h (Finset.mem_univ x)).elim

/-- A multilinear map is determined by its values on the tuples of basis vectors. -/
theorem ext_values (θ : MultilinearMap R (fun _ : Fin n => E) H) :
    ext b (fun x => θ fun i => b (x i)) = θ :=
  Module.Basis.ext_multilinear (fun _ => b) fun x => ext_basis b _ x

theorem ext_comp {H' : Type*} [AddCommGroup H'] [Module R H'] (T : H →ₗ[R] H')
    (F : (Fin n → β) → H) (v : Fin n → E) : ext b (fun x => T (F x)) v = T (ext b F v) := by
  simp only [ext_apply, map_sum, map_smul]

/-- The values of a form are in each subspace that contains its values on basis vectors. -/
theorem ext_mem {W : Submodule R H} {F : (Fin n → β) → H} (hF : ∀ x, F x ∈ W) (v : Fin n → E) :
    ext b F v ∈ W := by
  rw [ext_apply]
  exact W.sum_mem fun x _ => W.smul_mem _ (hF x)

end MathlibExt.MultilinearValues
