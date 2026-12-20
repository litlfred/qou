import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.GenericPathMem
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 16 of 21: `hatPt_spec`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hatPt_spec
-/

set_option autoImplicit false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric
variable {m : ℕ}

lemma hatPt_spec (hm : 0 < m) (x : confSet (m + 1)) :
    hatPt hm x ∈ ball (x : Fin (m + 1) → ℂ) (dC (x : Fin (m + 1) → ℂ) / 4) ∧
      Generic (hatPt hm x) := by
  unfold hatPt
  split_ifs with h
  · exact ⟨mem_ball_self (dC_quarter_pos hm x), h⟩
  · exact (exists_generic_mem_ball (x : Fin (m + 1) → ℂ) (dC_quarter_pos hm x)).choose_spec


end KZHolonomy
