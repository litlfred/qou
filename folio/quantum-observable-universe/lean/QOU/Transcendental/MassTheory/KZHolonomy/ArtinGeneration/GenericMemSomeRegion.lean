import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.RegionPathMem
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 14 of 21: `generic_mem_some_region`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 generic_mem_some_region
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric

variable {m : ℕ}


/-- A configuration with at most one pair of equal real parts lies in some region. -/
theorem generic_mem_some_region (hm : 0 < m) {z : Fin (m + 1) → ℂ} (hz : z ∈ confSet (m + 1))
    (hg : Generic z) : ∃ i : Equiv.Perm (Fin (m + 1)) × Fin m, z ∈ region i.1 i.2 := by
  obtain ⟨σ, hσ⟩ := exists_lexSorted hz
  by_cases ht : ∃ j : Fin m, (z (σ j.castSucc)).re = (z (σ j.succ)).re
  · obtain ⟨j, hj⟩ := ht
    refine ⟨(σ, j), fun k l hkl hns => ?_, fun hs => ?_⟩
    · rcases (hσ.re_le hkl.le).lt_or_eq with h | h
      · exact h
      exfalso
      refine hg ⟨(σ k, σ l, σ j.castSucc, σ j.succ), σ.injective.ne hkl.ne,
        σ.injective.ne (Fin.castSucc_lt_succ (i := j)).ne, ?_⟩ ⟨?_, ?_⟩
      · rintro (⟨e1, e2⟩ | ⟨e1, e2⟩)
        · exact hns ⟨σ.injective e1, σ.injective e2⟩
        · have e1' := σ.injective e1
          have e2' := σ.injective e2
          rw [e1', e2'] at hkl
          exact absurd hkl (not_lt.2 (Fin.castSucc_lt_succ (i := j)).le)
      · simp only [tieL_apply, h, sub_self]
      · simp only [tieL_apply, hj, sub_self]
    · have hlt := hσ (Fin.castSucc_lt_succ (i := j))
      simp only [Function.comp_apply] at hlt
      rw [lexKey_lt_iff] at hlt
      rcases hlt with h | h
      · linarith
      · have := hs.2
        rw [Complex.sub_im] at this
        linarith [h.2]
  · push_neg at ht
    have hre : ReSorted z σ := Fin.strictMono_iff_lt_succ.2 fun j =>
      lt_of_le_of_ne (hσ.re_le (Fin.castSucc_lt_succ (i := j)).le) (ht j)
    exact ⟨(σ, ⟨0, hm⟩), (mem_region_of_reSorted hre _).1⟩


end KZHolonomy
