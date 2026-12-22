import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.ReSortedGeneric
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 7 of 21: `basePt_inv_mem_region`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 basePt_inv_mem_region
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric

variable {m : ℕ}


lemma basePt_inv_mem_region (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) :
    basePt τ⁻¹ ∈ region τ j := (mem_region_of_reSorted (reSorted_basePt τ) j).1


end KZHolonomy
