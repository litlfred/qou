import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep.Mono

/-!
# `BraidRep`, step 2 of 5: `kz_isFlatOn_region`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep`. Names and namespaces are unchanged.

Archimedean step: `kz_isFlatOn_region`
-/

set_option autoImplicit false

open Set
namespace KZHolonomy
open QOU.MathlibExt.Braid
variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (κ c : ℂ)

omit [CompleteSpace A] in
lemma kz_isFlatOn_region :
    IsFlatOn (kzForm ρ κ c) (kzForm' ρ κ c) (kzRegion (m + 1)) :=
  (kzForm_isFlatOn ρ κ c).mono (kzRegion_subset_injective _)

end KZHolonomy
