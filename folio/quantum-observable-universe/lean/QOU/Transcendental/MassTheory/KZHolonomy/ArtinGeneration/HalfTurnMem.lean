import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.HalfTurnMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 12 of 21: `halfTurn_mem`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 halfTurn_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric

variable {m : ℕ}


lemma halfTurn_mem (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) :
    pathHom (halfTurn τ j) ∈ (halfTurnGen m).arrows _ _ :=
  Subgroupoid.subset_generated _ _ _ ⟨j, τ⁻¹, halfTurn τ j, fun _ => rfl, rfl⟩


end KZHolonomy
