import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.PathHomInv
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 4 of 21: `path_trans_mem`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 path_trans_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric

variable {m : ℕ}


lemma path_trans_mem {Y : Type*} [TopologicalSpace Y] {s : Set Y} {a b c : Y} {p : Path a b}
    {q : Path b c} (hp : ∀ t, p t ∈ s) (hq : ∀ t, q t ∈ s) (t : unitInterval) :
    (p.trans q) t ∈ s := by
  have : (p.trans q) t ∈ range (p.trans q) := mem_range_self t
  rw [Path.trans_range] at this
  rcases this with ⟨u, hu⟩ | ⟨u, hu⟩
  · rw [← hu]; exact hp u
  · rw [← hu]; exact hq u


end KZHolonomy
