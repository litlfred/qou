import MathlibExt.LarsonSweedler
import MathlibExt.InvertibleFromDual
import Mathlib.RingTheory.LocalRing.Module

/-!
# The theorem of Larson and Sweedler over a commutative ring

`A` is a Hopf algebra over a commutative ring `R`, finitely generated and projective as a module.

* `leftIntegrals_invertible`, `rightIntegrals_invertible`: the left integrals form an invertible module, and so do the right integrals.
* `antipode_bijective`: the antipode is bijective.
* `pairing_bijective`: `h ⊗ b ↦ h(· b)` is bijective from (left integrals) `⊗ A` to the dual of `A`.
* `rightIntegralsEquiv`: `h ↦ h ∘ S` carries the left integrals onto the right integrals.
* `integrals_rank_one`, `integrals_line`: over a local ring both modules of integrals are free of rank one; over a field
  they have dimension one.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace MathlibExt.LarsonSweedler

open CosemisimpleIntegral InvertibleFromDual

variable {R A : Type*} [CommRing R] [Ring A] [HopfAlgebra R A]

/-- `(h ∘ S)(a₁) S(a₂) = S applied to a₁ (h ∘ S)(a₂)`, read as `S(ro (h ∘ S) a) = lo h (S a)`. -/
theorem antipode_ro (h : Module.Dual R A) (a : A) :
    HopfAlgebra.antipode R (ro (h ∘ₗ HopfAlgebra.antipode R) a) = lo h (HopfAlgebra.antipode R a) := by
  change HopfAlgebra.antipode R (TensorProduct.lid R A ((h ∘ₗ HopfAlgebra.antipode R).rTensor A (comul a))) =
    TensorProduct.rid R A (h.lTensor A (comul (HopfAlgebra.antipode R a)))
  rw [show comul (HopfAlgebra.antipode R a) = _ from LinearMap.congr_fun (HopfAlgebra.comul_antipode (K := R) (A := A)) a]
  simp only [LinearMap.comp_apply]
  generalize comul (R := R) a = t
  induction t with
  | zero => simp only [map_zero]
  | add u v hu hv => simp only [map_add, hu, hv]
  | tmul u v => simp

variable [Module.Finite R A] [Module.Projective R A]

instance leftIntegrals_invertible : Module.Invertible R (leftIntegrals R A) := by
  obtain ⟨E, -⟩ := integralIso (R := R) (A := A)
  haveI : Module.Finite R (leftIntegrals R A) := (integral_projective (R := R) (A := A)).1
  haveI : Module.Projective R (leftIntegrals R A) := (integral_projective (R := R) (A := A)).2
  exact invertible_of_equiv_dual (R := R) (I := leftIntegrals R A) (A := A) E (1 : A) (counit (R := R) (A := A)) Bialgebra.counit_one

variable (R A) in
/-- `h ⊗ b ↦ h(· b)`. -/
noncomputable def pairing : leftIntegrals R A ⊗[R] A →ₗ[R] Module.Dual R A := TensorProduct.lift
  (LinearMap.mk₂ R (fun h b => h.1 ∘ₗ LinearMap.mulRight R b) (fun _ _ _ => rfl) (fun _ _ _ => rfl)
    (fun f a b => by ext x; simp [mul_add]) (fun r f a => by ext x; simp))

omit [Module.Finite R A] [Module.Projective R A] in
theorem pairing_tmul (h : leftIntegrals R A) (b x : A) : pairing R A (h ⊗ₜ b) x = h.1 (x * b) := rfl

theorem pairing_antipode : ∃ E : leftIntegrals R A ⊗[R] A ≃ₗ[R] Module.Dual R A,
    ∀ z, pairing R A ((HopfAlgebra.antipode R).lTensor _ z) = E z := by
  obtain ⟨E, hE⟩ := integralIso (R := R) (A := A)
  refine ⟨E, fun z => ?_⟩
  induction z with
  | zero => simp only [map_zero]
  | add u v hu hv => simp only [map_add, hu, hv]
  | tmul h a => ext x; rw [LinearMap.lTensor_tmul, pairing_tmul, hE]

/-- **The integrals are nondegenerate.** -/
theorem pairing_bijective : Function.Bijective (pairing R A) := by
  obtain ⟨E, hE⟩ := pairing_antipode (R := R) (A := A)
  have hs : Function.Surjective (pairing R A) := fun f => ⟨(HopfAlgebra.antipode R).lTensor _ (E.symm f), by rw [hE, E.apply_symm_apply]⟩
  haveI : Module.Finite R (leftIntegrals R A ⊗[R] A) := Module.Finite.equiv E.symm
  have hi := OrzechProperty.injective_of_surjective_endomorphism (E.symm.toLinearMap ∘ₗ pairing R A) (E.symm.surjective.comp hs)
  exact ⟨fun x y h => hi (congrArg E.symm h), hs⟩

variable (R A) in
/-- **The antipode is bijective.** -/
theorem antipode_bijective : Function.Bijective (HopfAlgebra.antipode R (A := A)) := by
  obtain ⟨E, hE⟩ := pairing_antipode (R := R) (A := A)
  rw [← Module.Invertible.lTensor_bijective_iff (M := leftIntegrals R A)]
  refine ⟨fun x y h => E.injective ?_, fun y => ⟨E.symm (pairing R A y), pairing_bijective.1 ?_⟩⟩
  · rw [← hE, ← hE, h]
  · rw [hE, E.apply_symm_apply]

/-- `h` is a left integral exactly when `h ∘ S` is a right integral. -/
theorem comp_antipode_mem_iff (h : Module.Dual R A) :
    h ∘ₗ HopfAlgebra.antipode R ∈ rightIntegrals R A ↔ h ∈ leftIntegrals R A := by
  have hb := antipode_bijective R A
  refine ⟨fun H a => ?_, fun H a => hb.1 ?_⟩
  · obtain ⟨b, rfl⟩ := hb.2 a
    rw [← antipode_ro, H b, map_smul, HopfAlgebra.antipode_one]
    rfl
  · rw [antipode_ro, H, map_smul, HopfAlgebra.antipode_one]
    rfl

variable (R A) in
/-- **`h ↦ h ∘ S` carries the left integrals onto the right integrals.** -/
noncomputable def rightIntegralsEquiv : leftIntegrals R A ≃ₗ[R] rightIntegrals R A :=
  LinearEquiv.ofBijective
    (((LinearEquiv.ofBijective _ (antipode_bijective R A)).dualMap.toLinearMap ∘ₗ (leftIntegrals R A).subtype).codRestrict _
      fun h => (comp_antipode_mem_iff h.1).2 h.2)
    ⟨fun h h' e => Subtype.ext ((LinearEquiv.ofBijective _ (antipode_bijective R A)).dualMap.injective (congrArg Subtype.val e)),
        fun g => by
      obtain ⟨h, hh⟩ := (LinearEquiv.ofBijective _ (antipode_bijective R A)).dualMap.surjective g.1
      have e : h ∘ₗ HopfAlgebra.antipode R = g.1 := hh
      exact ⟨⟨h, (comp_antipode_mem_iff h).1 (e ▸ g.2)⟩, Subtype.ext hh⟩⟩

theorem rightIntegralsEquiv_apply (h : leftIntegrals R A) (a : A) : (rightIntegralsEquiv R A h).1 a = h.1 (HopfAlgebra.antipode R a) :=
    rfl

instance rightIntegrals_invertible : Module.Invertible R (rightIntegrals R A) := .congr (rightIntegralsEquiv R A)

/-- **Over a local ring the left integrals and the right integrals are free of rank one.** -/
theorem integrals_rank_one [IsLocalRing R] : (Module.Free R (leftIntegrals R A) ∧ Module.finrank R (leftIntegrals R A) = 1) ∧
    Module.Free R (rightIntegrals R A) ∧ Module.finrank R (rightIntegrals R A) = 1 := by
  haveI : Module.Free R (leftIntegrals R A) := Module.free_of_flat_of_isLocalRing (R := R) (P := leftIntegrals R A)
  haveI : Module.Free R (rightIntegrals R A) := Module.free_of_flat_of_isLocalRing (R := R) (P := rightIntegrals R A)
  exact ⟨⟨inferInstance, Module.Invertible.finrank_eq_one R _⟩, inferInstance, Module.Invertible.finrank_eq_one R _⟩

omit [Module.Projective R A] in
/-- **Over a field the left integrals and the right integrals are lines.** -/
theorem integrals_line (hR : IsField R) : Module.finrank R (leftIntegrals R A) = 1 ∧ Module.finrank R (rightIntegrals R A) = 1 := by
  haveI : Module.Projective R A := by letI := hR.toField; exact Module.Projective.of_free (R := R) (P := A)
  haveI : IsLocalRing R := by letI := hR.toField; exact (inferInstance : IsLocalRing R)
  exact ⟨integrals_rank_one.1.2, integrals_rank_one.2.2⟩

end MathlibExt.LarsonSweedler
