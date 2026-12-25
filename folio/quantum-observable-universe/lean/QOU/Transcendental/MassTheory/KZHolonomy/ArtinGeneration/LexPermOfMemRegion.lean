import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.BasePtSwapInvMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 9 of 21: `lexPerm_of_mem_region`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lexPerm_of_mem_region
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric

variable {m : ℕ}


lemma lexPerm_of_mem_region {τ : Equiv.Perm (Fin (m + 1))} {j : Fin m} (z : confSet (m + 1))
    (hz : (z : Fin (m + 1) → ℂ) ∈ region τ j) :
    lexPerm z = τ ∨ lexPerm z = τ * Equiv.swap j.castSucc j.succ := by
  rcases lexSorted_of_mem_region hz with h | h
  · exact Or.inl (lexSorted_unique (lexPerm_spec z) h.2)
  · exact Or.inr (lexSorted_unique (lexPerm_spec z) h.2)


end KZHolonomy
