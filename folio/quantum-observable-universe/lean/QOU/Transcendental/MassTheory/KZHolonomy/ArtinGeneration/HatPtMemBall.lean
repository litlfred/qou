import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.HatPtOfGeneric
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 18 of 21: `hatPt_mem_ball`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hatPt_mem_ball
-/

set_option autoImplicit false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric
variable {m : ℕ}

lemma hatPt_mem_ball (hm : 0 < m) (x : confSet (m + 1)) :
    hatPt hm x ∈ ball (x : Fin (m + 1) → ℂ) (dC (x : Fin (m + 1) → ℂ)) :=
  ball_subset_ball (by have := dC_pos hm x.2; linarith) (hatPt_spec hm x).1

/-- `hatPt` as a point of `Conf`. -/
noncomputable def hatC (hm : 0 < m) (x : confSet (m + 1)) : confSet (m + 1) :=
  ⟨hatPt hm x, ball_dC_subset _ (hatPt_mem_ball hm x)⟩

/-- The segment from `x̂` to `x`. -/
noncomputable def hatSeg (hm : 0 < m) (x : confSet (m + 1)) : Path (hatC hm x) x :=
  segPathOf fun _ ht => ball_dC_subset _
    (segMap_mem_ball (hatPt_mem_ball hm x) (mem_ball_self (dC_pos hm x.2)) ht)

/-- The anchor of an arbitrary configuration: the anchor of `x̂`, then the segment to `x`. -/
noncomputable def anchor2 (hm : 0 < m) (x : confSet (m + 1)) :
    FundamentalGroupoid.mk (baseOf (hatC hm x)) ⟶ FundamentalGroupoid.mk x :=
  pathHom (anchorPath (hatC hm x)) ≫ pathHom (hatSeg hm x)


end KZHolonomy
