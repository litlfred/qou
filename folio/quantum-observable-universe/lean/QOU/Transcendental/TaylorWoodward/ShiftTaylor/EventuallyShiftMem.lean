/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShiftTaylor.HasDerivAtShift

set_option autoImplicit false

/-!
# ShiftTaylor: `eventually_shift_mem`
-/

set_option linter.unusedSectionVars false

namespace MathlibExt

open Topology Filter Set

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]

/-- small shifts stay in an open set, uniformly near a compact set -/
theorem eventually_shift_mem {K U : Set (ℝ × P)} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ s : ℝ, |s| < δ → shift y s ∈ U := by
  refine hK.induction_on (p := fun t => ∃ δ > 0, ∀ᶠ y in 𝓝ˢ t, ∀ s : ℝ, |s| < δ → shift y s ∈ U)
    ⟨1, one_pos, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨δ, hδ, h⟩; exact ⟨δ, hδ, h.filter_mono (nhdsSet_mono hst)⟩
  · rintro s t ⟨δ, hδ, h⟩ ⟨δ', hδ', h'⟩
    refine ⟨min δ δ', lt_min hδ hδ', ?_⟩
    rw [nhdsSet_union, eventually_sup]
    exact ⟨h.mono fun y hy s hs => hy s (hs.trans_le (min_le_left _ _)),
      h'.mono fun y hy s hs => hy s (hs.trans_le (min_le_right _ _))⟩
  · intro y hy
    have h : ∀ᶠ z : ℝ × (ℝ × P) in 𝓝 0 ×ˢ 𝓝 y, shift z.2 z.1 ∈ U := by
      rw [← nhds_prod_eq]
      exact (show Continuous fun z : ℝ × (ℝ × P) => shift z.2 z.1 by unfold shift; fun_prop).continuousAt.eventually_mem
        (hU.mem_nhds (by simpa using hKU hy))
    obtain ⟨p, hp, q, hq, hpq⟩ := eventually_prod_iff.1 h
    obtain ⟨δ, hδ, hb⟩ := Metric.eventually_nhds_iff.1 hp
    obtain ⟨u, hu, ho, hyu⟩ := eventually_nhds_iff.1 hq
    exact ⟨u, mem_nhdsWithin_of_mem_nhds (ho.mem_nhds hyu), δ, hδ, eventually_nhdsSet_iff_forall.2 fun z hz =>
      eventually_nhds_iff.2 ⟨u, fun w hw s hs => hpq (hb (by simpa using hs)) (hu w hw), ho, hz⟩⟩

end MathlibExt
