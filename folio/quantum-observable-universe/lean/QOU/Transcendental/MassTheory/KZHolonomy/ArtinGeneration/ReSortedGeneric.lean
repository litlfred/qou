import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.PathSymmMem
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 6 of 21: `ReSorted.generic`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ReSorted.generic
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric

variable {m : ℕ}


lemma ReSorted.generic {z : Fin (m + 1) → ℂ} {σ : Equiv.Perm (Fin (m + 1))}
    (h : ReSorted z σ) : Generic z := by
  intro q hq
  obtain ⟨h1, -⟩ := hq
  obtain ⟨hab, -⟩ := q.2
  set a := q.1.1
  set b := q.1.2.1
  simp only [tieL_apply] at h1
  have e : (z (σ (σ.symm a))).re = (z (σ (σ.symm b))).re := by
    simp only [Equiv.apply_symm_apply]; linarith
  exact hab (σ.symm.injective (h.injective e))


end KZHolonomy
