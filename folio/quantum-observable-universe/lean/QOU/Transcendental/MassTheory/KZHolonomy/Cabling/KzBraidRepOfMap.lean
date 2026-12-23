import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenFundOfMap

/-!
# The KZ representation commutes with continuous maps of Banach algebras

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
    PresentedGroup.ext fun j => Units.ext (by
      change (kzBraidRepOf hΩ' κ hE' (σ j) : A) = f (kzBraidRepOf hΩ κ hE (σ j))
      rw [kzBraidRepOf_σ, kzBraidRepOf_σ, map_mul, hP, genFundOf_map f hf (fun a b _ => h a b) hΩ hΩ'])
  rw [key]; rfl

end KZHolonomy
