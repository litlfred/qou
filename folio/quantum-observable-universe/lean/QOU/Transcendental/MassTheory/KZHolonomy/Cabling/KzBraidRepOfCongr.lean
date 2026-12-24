import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep

/-!
# The KZ representation depends only on the residues and the permutations

Archimedean step: T3 `kzBraidRepOf_congr`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General

/-- Equal data give equal KZ representations. -/
theorem kzBraidRepOf_congr {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    {P P' : Equiv.Perm (Fin (n + 1)) →* A} {Ω Ω' : Fin (n + 1) → Fin (n + 1) → A} (hP : P = P')
    (hΩ : Ω = Ω') (h1 : FourT Ω) (h1' : FourT Ω') (h2 : Equivariant P Ω) (h2' : Equivariant P' Ω')
    (κ : ℂ) : kzBraidRepOf h1 κ h2 = kzBraidRepOf h1' κ h2' := by
  subst hP hΩ; rfl

end KZHolonomy.Cabling
