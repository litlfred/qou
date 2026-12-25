/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.UniformTaylor.QuadraticBoundAt

set_option autoImplicit false

/-!
# UniformTaylor: `quadratic_bound`
-/

namespace MathlibExt

open Topology Filter Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **The uniform bound near a compact set.** -/
theorem quadratic_bound {Ψ : ℝ × E → ℝ} {K : Set E} (hK : IsCompact K)
    (h2 : ∀ y ∈ K, ContDiffAt ℝ 2 Ψ (0, y)) (h0 : ∀ y ∈ K, ∀ᶠ z in 𝓝 y, Ψ (0, z) = 0)
    (h1 : ∀ y ∈ K, ∀ᶠ z in 𝓝 y, HasDerivAt (fun h => Ψ (h, z)) 0 0) :
    ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ h : ℝ, |h| < δ → |Ψ (h, y)| ≤ C * h ^ 2 := by
  refine hK.induction_on (p := fun s => ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ s, ∀ h : ℝ, |h| < δ → |Ψ (h, y)| ≤ C * h ^ 2)
    ⟨0, le_rfl, 1, one_pos, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, δ, hδ, h⟩
    exact ⟨C, hC, δ, hδ, h.filter_mono (nhdsSet_mono hst)⟩
  · rintro s t ⟨C, hC, δ, hδ, h⟩ ⟨C', hC', δ', hδ', h'⟩
    refine ⟨max C C', hC.trans (le_max_left _ _), min δ δ', lt_min hδ hδ', ?_⟩
    rw [nhdsSet_union, eventually_sup]
    exact ⟨h.mono fun y hy h hh => (hy h (hh.trans_le (min_le_left _ _))).trans
        (mul_le_mul_of_nonneg_right (le_max_left _ _) (sq_nonneg _)),
      h'.mono fun y hy h hh => (hy h (hh.trans_le (min_le_right _ _))).trans
        (mul_le_mul_of_nonneg_right (le_max_right _ _) (sq_nonneg _))⟩
  · intro y hy
    obtain ⟨C, hC, δ, hδ, h⟩ := quadratic_bound_at (h2 y hy) (h0 y hy) (h1 y hy)
    obtain ⟨u, hu, ho, hyu⟩ := eventually_nhds_iff.1 h
    exact ⟨u, mem_nhdsWithin_of_mem_nhds (ho.mem_nhds hyu), C, hC, δ, hδ,
      eventually_nhdsSet_iff_forall.2 fun z hz => eventually_nhds_iff.2 ⟨u, hu, ho, hz⟩⟩

end MathlibExt
