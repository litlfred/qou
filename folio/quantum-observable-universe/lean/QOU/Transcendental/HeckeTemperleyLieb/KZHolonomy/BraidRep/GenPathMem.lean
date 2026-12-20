import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep.KzIsFlatOnRegion

/-!
# `BraidRep`, step 3 of 5: `genPath_mem`

Split from `QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep`. Names and namespaces are unchanged.

Archimedean step: `genPath_mem`
-/

set_option autoImplicit false

open Set
namespace KZHolonomy
open QOU.MathlibExt.Braid
variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (κ c : ℂ)

lemma genPath_mem (j : Fin m) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) :
    genPath j t ∈ kzRegion (m + 1) := by
  simpa using genPath_comp_mem j 1 (by simp) ht

end KZHolonomy
