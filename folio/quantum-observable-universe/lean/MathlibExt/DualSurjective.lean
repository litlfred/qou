import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.RingTheory.Noetherian.Orzech

/-!
# A surjection from a finite projective module onto its dual is a bijection

Over a field this is the count of dimensions. Over a commutative ring, a section `s` of the surjection
`f : M → M*` gives a surjection `M → M* → M** = M`, `x ↦ sᵗ (f x)`. A surjective endomorphism of a
finitely generated module is injective, so `f` is injective.
-/

set_option autoImplicit false

namespace MathlibExt

open Module

/-- A linear surjection from a finitely generated projective module onto its dual is a bijection. -/
theorem bijective_of_surjective_dual {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    [Module.Finite R M] [Module.Projective R M] {f : M →ₗ[R] Dual R M}
    (hf : Function.Surjective f) : Function.Bijective f := by
  refine ⟨?_, hf⟩
  obtain ⟨s, hs⟩ := Module.projective_lifting_property f LinearMap.id hf
  have h1 : Function.Surjective s.dualMap := fun x =>
    ⟨f.dualMap x, LinearMap.ext fun y => congrArg x (LinearMap.congr_fun hs y)⟩
  have h2 : Function.Surjective ((evalEquiv R M).symm.toLinearMap ∘ₗ s.dualMap ∘ₗ f) :=
    (evalEquiv R M).symm.surjective.comp (h1.comp hf)
  have h3 := OrzechProperty.injective_of_surjective_endomorphism _ h2
  intro x y h
  refine h3 ?_
  simp only [LinearMap.comp_apply, h]

end MathlibExt
