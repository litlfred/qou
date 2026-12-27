import MathlibExt.FibreLoopScalar
import MathlibExt.VacuumAlgebraNoetherianIff

/-!
# The vacuum algebra of a coform that satisfies a snake identity

Let `M` be a module with a finite basis over a commutative ring, and let `η : R → M ⊗ M` and `ε : M ⊗ M → R` satisfy a snake
identity. Then `η` is non-degenerate (`nondegenerate_of_snake`), and `ε` is surjective if `M` has positive rank
(`surjective_of_snake`). The scalars are the degree zero quotient of the vacuum algebra, so they are Noetherian if the algebra is
(`isNoetherianRing_of_vac`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct Module

namespace MathlibExt.VacuumAlgebra

universe w v u

variable {R : Type w} [CommRing R]

section Snake

variable {M : ModuleCat.{w} R} {n : ℕ} (b : Basis (Fin n) R M) (η' : 𝟙_ (ModuleCat.{w} R) ⟶ tensorObj M M)
  (ε' : tensorObj M M ⟶ 𝟙_ (ModuleCat.{w} R)) (h : (λ_ M).inv ≫ η' ▷ M ≫ (α_ M M M).hom ≫ M ◁ ε' ≫ (ρ_ M).hom = 𝟙 M)

include h in
theorem snake_coeff (i k : Fin n) :
    ∑ j, coformCoeffs b (η'.hom (1 : R)) i j * (ε'.hom (b j ⊗ₜ[R] b k) : R) = if i = k then 1 else 0 := by
  have hw : (η'.hom (1 : R) : M ⊗[R] M) = ∑ i, ∑ j, coformCoeffs b (η'.hom (1 : R)) i j • (b i ⊗ₜ[R] b j) := by
    conv_lhs => rw [← (b.tensorProduct b).sum_repr (η'.hom (1 : R)), Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Basis.tensorProduct_apply]; rfl
  have hx := congrArg (fun φ : M ⟶ M => φ.hom (b k)) h
  have key : ∀ t : M ⊗[R] M, (ρ_ M).hom.hom ((M ◁ ε').hom ((α_ M M M).hom.hom (t ⊗ₜ[R] b k))) =
      TensorProduct.rid R M ((LinearMap.lTensor M ε'.hom) (TensorProduct.assoc R M M M (t ⊗ₜ[R] b k))) := fun t => rfl
  have h0 : (λ_ M).inv.hom (b k) = (1 : R) ⊗ₜ[R] b k := rfl
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply, h0, ModuleCat.hom_id, LinearMap.id_apply] at hx
  have hx' := (key _).symm.trans hx
  rw [hw] at hx'
  simp only [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul', map_sum, map_smul, TensorProduct.assoc_tmul, LinearMap.lTensor_tmul,
    TensorProduct.rid_tmul] at hx'
  have h2 := congrArg (fun m => b.repr m i) hx'
  simp only [map_sum, map_smul, Finsupp.finset_sum_apply, Finsupp.smul_apply, Basis.repr_self, Finsupp.single_apply, smul_eq_mul,
    mul_ite, mul_one, mul_zero] at h2
  rw [Finset.sum_eq_single i (fun i' _ hi => Finset.sum_eq_zero fun j _ => if_neg hi)
    (fun hi => (hi (Finset.mem_univ i)).elim)] at h2
  simp only [if_true] at h2
  exact h2.trans (if_congr eq_comm rfl rfl)

include h in
theorem nondegenerate_of_snake : Nondegenerate b (η'.hom (1 : R)) :=
  ⟨fun j k => ε'.hom (b j ⊗ₜ[R] b k), fun i k => snake_coeff b η' ε' h i k⟩

include b h in
theorem surjective_of_snake (hn : 0 < n) : Function.Surjective ε'.hom := fun r => by
  have h1 := snake_coeff b η' ε' h ⟨0, hn⟩ ⟨0, hn⟩
  rw [if_pos rfl] at h1
  refine ⟨r • ∑ j, coformCoeffs b (η'.hom (1 : R)) ⟨0, hn⟩ j • (b j ⊗ₜ[R] b ⟨0, hn⟩), ?_⟩
  rw [map_smul, map_sum]
  simp only [map_smul]
  exact (congrArg (r • ·) h1).trans (mul_one r)

end Snake

/-- The relation has no term of degree zero. -/
theorem algebraMapInv_relator {M : Type v} [AddCommGroup M] [Module R M] (t : M ⊗[R] M) :
    TensorAlgebra.algebraMapInv (relator R t) = 0 := by
  induction t using TensorProduct.induction_on with
  | zero => simp [relator]
  | tmul a b => simp [TensorAlgebra.algebraMapInv]
  | add x y hx hy => rw [relator, map_add, map_add, ← relator, ← relator, hx, hy, add_zero]

/-- The scalars are a quotient of the vacuum algebra. -/
theorem isNoetherianRing_of_vac {M : Type v} [AddCommGroup M] [Module R M] (t : M ⊗[R] M) (h : IsNoetherianAlg (Vac R t)) :
    IsNoetherianRing R := by
  haveI := h.1
  let f : Vac R t →ₐ[R] R := RingQuot.liftAlgHom R ⟨TensorAlgebra.algebraMapInv, by
    rintro _ _ ⟨⟩
    rw [algebraMapInv_relator, map_zero]⟩
  exact isNoetherianRing_of_surjective _ _ f.toRingHom fun r => ⟨algebraMap R _ r, f.commutes r⟩

end MathlibExt.VacuumAlgebra
