import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMap

/-!
# The KZ representation commutes with continuous maps of Banach algebras

On the generators this is `Cabling.map_kzBraidRepOf_σ`; both sides are homomorphisms of the braid group.

Archimedean step: T3 `kzBraidRepOf_map`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormedRing B] [NormedAlgebra ℂ B]
  [CompleteSpace B]

theorem kzBraidRepOf_map (f : B →ₐ[ℂ] A) (hf : Continuous f) {Ω : Fin (m + 1) → Fin (m + 1) → B}
    {Ω' : Fin (m + 1) → Fin (m + 1) → A} {P : Equiv.Perm (Fin (m + 1)) →* B} {P' : Equiv.Perm (Fin (m + 1)) →* A}
    (h : ∀ a b, Ω' a b = f (Ω a b)) (hP : ∀ π, P' π = f (P π)) (hΩ : General.FourT Ω) (hΩ' : General.FourT Ω')
    (hE : General.Equivariant P Ω) (hE' : General.Equivariant P' Ω') (κ : ℂ) (β : BraidGroup m) :
    (kzBraidRepOf hΩ' κ hE' β : A) = f (kzBraidRepOf hΩ κ hE β) := by
  have key : kzBraidRepOf hΩ' κ hE' = (Units.map (f : B →* A)).comp (kzBraidRepOf hΩ κ hE) :=
    PresentedGroup.ext fun j => Units.ext
      (Cabling.map_kzBraidRepOf_σ ⟨f, hf⟩ hΩ hE hΩ' hE' (fun a b => (h a b).symm) (fun _ => (hP _).symm) κ j).symm
  rw [key]; rfl

end KZHolonomy
