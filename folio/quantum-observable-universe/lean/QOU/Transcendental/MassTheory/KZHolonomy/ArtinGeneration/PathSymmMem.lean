import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.PathTransMem
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 5 of 21: `path_symm_mem`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 path_symm_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric

variable {m : ℕ}


lemma path_symm_mem {Y : Type*} [TopologicalSpace Y] {s : Set Y} {a b : Y} {p : Path a b}
    (hp : ∀ t, p t ∈ s) (t : unitInterval) : p.symm t ∈ s := by
  rw [Path.symm_apply]; exact hp _


end KZHolonomy
