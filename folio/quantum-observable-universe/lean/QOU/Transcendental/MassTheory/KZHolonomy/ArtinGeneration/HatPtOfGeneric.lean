import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.HatPtSpec
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 17 of 21: `hatPt_of_generic`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hatPt_of_generic
-/

set_option autoImplicit false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric
variable {m : ℕ}

lemma hatPt_of_generic (hm : 0 < m) {x : confSet (m + 1)} (h : Generic (x : Fin (m + 1) → ℂ)) :
    hatPt hm x = x := by
  unfold hatPt
  split_ifs
  rfl


end KZHolonomy
