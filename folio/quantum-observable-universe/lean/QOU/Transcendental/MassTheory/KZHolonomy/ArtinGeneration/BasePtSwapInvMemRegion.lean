import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.BasePtInvMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 8 of 21: `basePt_swap_inv_mem_region`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 basePt_swap_inv_mem_region
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric

variable {m : ℕ}


lemma basePt_swap_inv_mem_region (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) :
    basePt (τ * Equiv.swap j.castSucc j.succ)⁻¹ ∈ region τ j := by
  have := (mem_region_of_reSorted (reSorted_basePt (τ * Equiv.swap j.castSucc j.succ)) j).2
  rwa [mul_swap_swap] at this


end KZHolonomy
