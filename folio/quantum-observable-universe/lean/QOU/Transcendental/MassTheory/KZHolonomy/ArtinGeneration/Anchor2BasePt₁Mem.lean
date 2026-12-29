import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.HatPtMemBall
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 19 of 21: `anchor2_basePt₁_mem`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 anchor2_basePt₁_mem
-/

set_option autoImplicit false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric
variable {m : ℕ}

lemma anchor2_basePt₁_mem (hm : 0 < m) :
    anchor2 hm (basePt₁ m) ∈ (halfTurnGen m).arrows _ _ := by
  have hg : Generic ((basePt₁ m : confSet (m + 1)) : Fin (m + 1) → ℂ) := by
    have := reSorted_basePt (1 : Equiv.Perm (Fin (m + 1)))
    rw [inv_one] at this
    exact this.generic
  have hh : (hatC hm (basePt₁ m) : Fin (m + 1) → ℂ) = basePt 1 := hatPt_of_generic hm hg
  have hl : lexPerm (hatC hm (basePt₁ m)) = 1 := by
    have h1 := (reSorted_basePt (1 : Equiv.Perm (Fin (m + 1)))).lexSorted
    rw [inv_one, ← hh] at h1
    exact lexSorted_unique (lexPerm_spec _) h1
  have hmem : basePt (1 : Equiv.Perm (Fin (m + 1))) ∈ region 1 (⟨0, hm⟩ : Fin m) := by
    have := basePt_inv_mem_region (1 : Equiv.Perm (Fin (m + 1))) ⟨0, hm⟩
    rwa [inv_one] at this
  unfold anchor2
  rw [pathHom_comp]
  refine region_path_mem (τ := 1) (j := ⟨0, hm⟩) _ (path_trans_mem
    (s := Subtype.val ⁻¹' region 1 (⟨0, hm⟩ : Fin m)) (fun t => ?_) (fun t => ?_)) ?_ ?_
  · show segMap (basePt (lexPerm (hatC hm (basePt₁ m)))⁻¹)
      ((hatC hm (basePt₁ m) : confSet (m + 1)) : Fin (m + 1) → ℂ) (t : ℝ) ∈
      region 1 (⟨0, hm⟩ : Fin m)
    rw [hl, hh, inv_one, segMap_self]; exact hmem
  · show segMap ((hatC hm (basePt₁ m) : confSet (m + 1)) : Fin (m + 1) → ℂ)
      ((basePt₁ m : confSet (m + 1)) : Fin (m + 1) → ℂ) (t : ℝ) ∈
      region 1 (⟨0, hm⟩ : Fin m)
    rw [hh]; show segMap (basePt 1) (basePt 1) (t : ℝ) ∈ region 1 (⟨0, hm⟩ : Fin m)
    rw [segMap_self]; exact hmem
  · left; apply Subtype.ext
    show basePt (lexPerm (hatC hm (basePt₁ m)))⁻¹ = basePt (1 : Equiv.Perm (Fin (m + 1)))⁻¹
    rw [hl]
  · left; apply Subtype.ext
    show basePt 1 = basePt (1 : Equiv.Perm (Fin (m + 1)))⁻¹
    rw [inv_one]


end KZHolonomy
