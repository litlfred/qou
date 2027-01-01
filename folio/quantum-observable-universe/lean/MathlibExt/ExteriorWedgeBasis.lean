import MathlibExt.QuantumExterior
import Mathlib.Data.Finset.Sum
import Mathlib.Data.Sum.Order
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The basis of the exterior algebra of a free module

* `wedgeBasis`: for a basis `b` of `M` indexed by a linear order, the increasing products
  `b_{i_1} ∧ ⋯ ∧ b_{i_p}` are a basis of `ExteriorAlgebra R M`, indexed by the finite sets of indices;
* `wedgeBasisProd`: for bases `b` of `M` and `c` of `N`, the products `b_S ∧ c_T` are a basis of
  `ExteriorAlgebra R (M × N)`.

Every commutative ring. The proof compares with the model on finitely supported functions
(`QExterior` with parameter `-1`), whose product is defined by the signs.

This is standard: Bourbaki, Algebra I, Chapter III, §7.8, Theorem 1.
-/

set_option autoImplicit false

open QExterior

namespace MathlibExt.ExteriorWedge

variable {R M N ι κ : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
variable [LinearOrder ι] [LinearOrder κ]

open ExteriorAlgebra (ι)

theorem isQExterior_ι (y : ι → M) :
    IsQExterior (-1 : R) fun i => ExteriorAlgebra.ι R (y i) where
  sq _ := ExteriorAlgebra.ι_sq_zero _
  swap {i k} _ := by
    rw [neg_one_smul]; exact eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap _ _)

theorem constr_sq [Fintype ι] (b : Module.Basis ι R M) (v : M) :
    b.constr R (gen R (-1 : R)) v * b.constr R (gen R (-1 : R)) v = 0 := by
  have h := isQExterior_gen (ι := ι) R (-1)
  have anti : ∀ i j, gen R (-1 : R) i * gen R (-1 : R) j + gen R (-1 : R) j * gen R (-1 : R) i
      = (0 : QExterior ι R (-1)) := by
    intro i j
    rcases lt_trichotomy i j with hij | rfl | hij
    · rw [h.swap hij, neg_one_smul, add_neg_cancel]
    · rw [h.sq, add_zero]
    · rw [h.swap hij, neg_one_smul, neg_add_cancel]
  rw [Module.Basis.constr_apply_fintype]
  generalize b.equivFun v = c
  induction (Finset.univ : Finset ι) using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, add_mul, mul_add, mul_add, ih, add_zero, smul_mul_smul_comm, h.sq,
      smul_zero, zero_add, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun x _ => ?_
    rw [smul_mul_smul_comm, smul_mul_smul_comm, mul_comm (c x), ← smul_add, anti, smul_zero]

/-- The exterior algebra of a free module is the model on finitely supported functions. -/
noncomputable def modelEquiv [Fintype ι] (b : Module.Basis ι R M) :
    QExterior ι R (-1) ≃ₐ[R] ExteriorAlgebra R M :=
  AlgEquiv.ofAlgHom (lift _ (isQExterior_ι b))
    (ExteriorAlgebra.lift R ⟨b.constr R (gen R (-1 : R)), constr_sq b⟩)
    (ExteriorAlgebra.hom_ext (b.ext fun i => by
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, AlgHom.comp_apply,
        ExteriorAlgebra.lift_ι_apply, Module.Basis.constr_basis, lift_gen, AlgHom.id_apply]))
    (algHom_ext fun i => by
      rw [AlgHom.comp_apply, lift_gen, ExteriorAlgebra.lift_ι_apply, Module.Basis.constr_basis,
        AlgHom.id_apply])

/-- The increasing products of basis vectors. -/
noncomputable def wedgeBasis [Fintype ι] (b : Module.Basis ι R M) :
    Module.Basis (Finset ι) R (ExteriorAlgebra R M) :=
  (QExterior.basis ι R (-1)).map (modelEquiv b).toLinearEquiv

theorem wedgeBasis_apply [Fintype ι] (b : Module.Basis ι R M) (S : Finset ι) :
    wedgeBasis b S = mon (fun i => ExteriorAlgebra.ι R (b i)) S :=
  lift_basis _ (isQExterior_ι b) S

theorem mon_map {A : Type*} [Ring A] (e : ι ↪o κ) (y : κ → A) (S : Finset ι) :
    mon y (S.map e.toEmbedding) = mon (y ∘ e) S := by
  induction S using Finset.induction_on_min with
  | empty => simp
  | insert m S hm ih =>
    rw [mon_insert _ hm, Finset.map_insert, mon_insert, ih]; · rfl
    intro s hs
    obtain ⟨t, ht, rfl⟩ := Finset.mem_map.1 hs
    exact e.lt_iff_lt.2 (hm t ht)

/-- The products `b_S ∧ c_T` are a basis of the exterior algebra of `M × N`. -/
noncomputable def wedgeBasisProd [Fintype ι] [Fintype κ] (b : Module.Basis ι R M)
    (c : Module.Basis κ R N) :
    Module.Basis (Finset ι × Finset κ) R (ExteriorAlgebra R (M × N)) :=
  (wedgeBasis ((b.prod c).reindex toLex)).reindex
    ((Equiv.finsetCongr toLex.symm).trans Finset.sumEquiv.toEquiv)

theorem wedgeBasisProd_apply [Fintype ι] [Fintype κ] (b : Module.Basis ι R M)
    (c : Module.Basis κ R N) (p : Finset ι × Finset κ) :
    wedgeBasisProd b c p = mon (fun i => ExteriorAlgebra.ι R ((b i, 0) : M × N)) p.1 *
      mon (fun j => ExteriorAlgebra.ι R ((0, c j) : M × N)) p.2 := by
  obtain ⟨S, T⟩ := p
  set y : ι ⊕ₗ κ → ExteriorAlgebra R (M × N) :=
    fun i => ExteriorAlgebra.ι R ((b.prod c).reindex toLex i) with hy
  let l : ι ↪o ι ⊕ₗ κ := OrderEmbedding.ofStrictMono Sum.inlₗ fun _ _ h => Sum.Lex.inl_lt_inl_iff.2 h
  let r : κ ↪o ι ⊕ₗ κ := OrderEmbedding.ofStrictMono Sum.inrₗ fun _ _ h => Sum.Lex.inr_lt_inr_iff.2 h
  have h1 : wedgeBasisProd b c (S, T) = mon y (S.map l.toEmbedding ∪ T.map r.toEmbedding) := by
    rw [wedgeBasisProd, Module.Basis.reindex_apply, wedgeBasis_apply]
    congr 1
    ext x
    simp only [Finset.sumEquiv, l, r]
    rcases x with x | x <;> simp [Finset.mem_disjSum, Equiv.finsetCongr_symm, Equiv.finsetCongr_apply, Finset.mem_map_equiv] <;> rfl
  have h2 : ∀ s ∈ S.map l.toEmbedding, ∀ t ∈ T.map r.toEmbedding, s < t := by
    intro s hs t ht
    obtain ⟨a, _, rfl⟩ := Finset.mem_map.1 hs
    obtain ⟨d, _, rfl⟩ := Finset.mem_map.1 ht
    exact Sum.Lex.inl_lt_inr _ _
  have h3 := (isQExterior_ι (R := R) fun i => (b.prod c).reindex toLex i).mon_mul_mon
    (S.map l.toEmbedding) (T.map r.toEmbedding)
  rw [coeff_of_disjoint, inv_eq_zero h2, pow_zero, one_smul] at h3
  · rw [h1, ← h3, mon_map, mon_map]
    congr 2 <;> funext i <;> simp [l, r]
  · exact Finset.disjoint_left.2 fun x hx hx' => lt_irrefl _ (h2 x hx x hx')

end MathlibExt.ExteriorWedge
