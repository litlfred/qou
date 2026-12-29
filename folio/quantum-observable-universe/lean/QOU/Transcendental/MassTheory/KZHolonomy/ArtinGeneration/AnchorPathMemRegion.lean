import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.LexPermOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 10 of 21: `anchorPath_mem_region`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 anchorPath_mem_region
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric

variable {m : ℕ}


theorem anchorPath_mem_region {τ : Equiv.Perm (Fin (m + 1))} {j : Fin m} (z : confSet (m + 1))
    (hz : (z : Fin (m + 1) → ℂ) ∈ region τ j) (t : unitInterval) :
    (anchorPath z t : Fin (m + 1) → ℂ) ∈ region τ j := by
  show segMap (basePt (lexPerm z)⁻¹) (z : Fin (m + 1) → ℂ) (t : ℝ) ∈ region τ j
  rcases (t.2.2 : (t : ℝ) ≤ 1).lt_or_eq with ht | ht
  · obtain ⟨h1, h2⟩ := mem_region_of_reSorted (reSorted_seg (lexPerm_spec z) t.2.1 ht) j
    rcases lexPerm_of_mem_region z hz with e | e
    · rw [e] at h1 ⊢; exact h1
    · rw [e] at h2 ⊢; rwa [mul_swap_swap] at h2
  · rw [ht, segMap_one]; exact hz


end KZHolonomy
