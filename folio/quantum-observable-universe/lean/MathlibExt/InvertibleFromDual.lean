import MathlibExt.EndomorphismCoefficient
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.RingTheory.OrzechProperty
import Mathlib.RingTheory.Nakayama
import Mathlib.RingTheory.PicardGroup

/-!
# A module `I` with `I ⊗ A ≅ A*` is invertible

`I` and `A` are finitely generated projective modules over a commutative ring, and `A` has an element `u` and a
functional `e` with `e(u) = 1`.
If `I ⊗ A` is isomorphic to the dual of `A`, then `I` is invertible (`invertible_of_equiv_dual`): the evaluation `I* ⊗ I
→ R` is bijective.

The evaluation is onto by Nakayama's lemma. It is injective because `(I* ⊗ I) ⊗ A` is isomorphic to `A`, and a
surjective endomorphism of a finitely
generated module is injective.
-/

set_option autoImplicit false

open TensorProduct

namespace MathlibExt.InvertibleFromDual

variable {R : Type*} [CommRing R]

section

variable {M : Type*} [AddCommGroup M] [Module R M] [Module.Finite R M] [Module.Projective R M]

variable (R M) in
theorem exists_dual_id : ∃ t : Module.Dual R M ⊗[R] M, dualTensorHom R M M t = LinearMap.id := by
  obtain ⟨n, f, g, -, -, h⟩ := Module.Finite.exists_comp_eq_id_of_projective R M
  refine ⟨∑ i, (LinearMap.proj i ∘ₗ g) ⊗ₜ f (Pi.single i 1), LinearMap.ext fun a => ?_⟩
  rw [map_sum, LinearMap.sum_apply]
  simp only [dualTensorHom_apply, LinearMap.comp_apply, LinearMap.proj_apply, ← map_smul, ← map_sum]
  conv_rhs => rw [← h]
  rw [LinearMap.comp_apply]
  congr 1
  ext j
  simp [Finset.sum_apply, Pi.single_apply]

/-- `M* ⊗ N → Hom(M, N)` is bijective when `M` is finitely generated and projective. -/
theorem dualTensorHom_bijective (N : Type*) [AddCommGroup N] [Module R N] : Function.Bijective (dualTensorHom R M N) := by
  obtain ⟨t, ht⟩ := exists_dual_id R M
  refine ⟨fun s s' h => ?_, fun f => ⟨f.lTensor _ t, ?_⟩⟩
  · rw [← Coalgebra.lTensor_dualTensorHom t s ht, ← Coalgebra.lTensor_dualTensorHom t s' ht, h]
  · have h : ∀ s : Module.Dual R M ⊗[R] M, dualTensorHom R M N (f.lTensor _ s) = f ∘ₗ dualTensorHom R M M s := fun s => by
      induction s with
      | zero => simp
      | add x y hx hy => simp only [map_add, hx, hy, LinearMap.comp_add]
      | tmul x y => ext a; simp
    rw [h, ht, LinearMap.comp_id]

end

variable {I A : Type*} [AddCommGroup I] [Module R I] [Module.Finite R I] [Module.Projective R I]
  [AddCommGroup A] [Module R A] [Module.Finite R A] [Module.Projective R A]

omit [Module.Finite R A] [Module.Projective R A] in
theorem contract_surjective (E : I ⊗[R] A ≃ₗ[R] Module.Dual R A) (u : A) (e : Module.Dual R A) (h : e u = 1) :
    Function.Surjective (contractLeft R I) := by
  let T : Ideal R := LinearMap.range (contractLeft R I)
  obtain ⟨t, ht⟩ := exists_dual_id R I
  have h1 : (⊤ : Submodule R I) ≤ T • ⊤ := fun x _ => by
    have k : ∀ s : Module.Dual R I ⊗[R] I, dualTensorHom R I I s x ∈ T • (⊤ : Submodule R I) := fun s => by
      induction s with
      | zero => simp
      | add a b ha hb => rw [map_add, LinearMap.add_apply]; exact add_mem ha hb
      | tmul f y => rw [dualTensorHom_apply]; exact Submodule.smul_mem_smul ⟨f ⊗ₜ x, contractLeft_apply f x⟩ trivial
    have := k t
    rwa [ht] at this
  obtain ⟨r, hr, h2⟩ := Submodule.exists_sub_one_mem_and_smul_eq_zero_of_fg_of_le_smul T ⊤ Module.Finite.fg_top h1
  have h3 : ∀ z : I ⊗[R] A, r • z = 0 := fun z => by
    induction z with
    | zero => simp
    | add a b ha hb => rw [smul_add, ha, hb, add_zero]
    | tmul x a => rw [smul_tmul', h2 x trivial, zero_tmul]
  have h4 : r = 0 := by
    have k : r • e = 0 := by rw [← E.apply_symm_apply e, ← map_smul, h3, map_zero]
    simpa [h] using LinearMap.congr_fun k u
  have h5 : (1 : R) ∈ T := by simpa [h4] using neg_mem hr
  intro x
  obtain ⟨z, hz⟩ := h5
  exact ⟨x • z, by rw [map_smul, hz, smul_eq_mul, mul_one]⟩

/-- **`I ⊗ A ≅ A*` makes `I` invertible.** -/
theorem invertible_of_equiv_dual (E : I ⊗[R] A ≃ₗ[R] Module.Dual R A) (u : A) (e : Module.Dual R A)
    (h : e u = 1) : Module.Invertible R I := by
  have hs := contract_surjective E u e h
  let c := contractLeft R I
  let Φ : (Module.Dual R I ⊗[R] I) ⊗[R] A ≃ₗ[R] A :=
    (TensorProduct.assoc R _ _ _).trans <| (E.lTensor (Module.Dual R I)).trans <|
      (LinearEquiv.ofBijective _ (dualTensorHom_bijective (R := R) (M := I) (Module.Dual R A))).trans <|
      (TensorProduct.lift.equiv R I A R).trans <| (E.symm.dualMap).trans (Module.evalEquiv R A).symm
  let g : A →ₗ[R] A := (TensorProduct.lid R A).toLinearMap ∘ₗ c.rTensor A ∘ₗ Φ.symm.toLinearMap
  have g1 : Function.Surjective g := (TensorProduct.lid R A).surjective.comp ((LinearMap.rTensor_surjective A hs).comp Φ.symm.surjective)
  have g2 := OrzechProperty.injective_of_surjective_endomorphism g g1
  refine ⟨⟨(injective_iff_map_eq_zero _).2 fun x hx => ?_, hs⟩⟩
  have h1 : g (Φ (x ⊗ₜ u)) = 0 := by
    change TensorProduct.lid R A (c.rTensor A (Φ.symm (Φ (x ⊗ₜ u)))) = 0
    rw [Φ.symm_apply_apply, LinearMap.rTensor_tmul, show c x = 0 from hx, zero_tmul, map_zero]
  have h2 : x ⊗ₜ[R] u = 0 := Φ.injective ((g2 (h1.trans (map_zero g).symm)).trans (map_zero Φ).symm)
  have h3 := congrArg (fun z => TensorProduct.rid R _ (e.lTensor _ z)) h2
  simpa [h] using h3

end MathlibExt.InvertibleFromDual
