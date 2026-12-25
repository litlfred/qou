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

omit [CompleteSpace A] in
/-- The KZ form with any 4T residues is flat on the star-shaped region `kzRegion`. -/
lemma kz_isFlatOn_region {Ω : Fin (m + 1) → Fin (m + 1) → A} (hΩ : General.FourT Ω) (κ : ℂ) :
    IsFlatOn (kzFormOf Ω κ) (kzForm'Of Ω κ) (kzRegion (m + 1)) :=
  (kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective _)

end KZHolonomy
