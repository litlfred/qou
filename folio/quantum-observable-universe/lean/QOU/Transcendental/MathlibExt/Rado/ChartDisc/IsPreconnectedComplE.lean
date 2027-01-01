/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.IsPreconnectedAnnulus

/-!
# Chart discs on a surface modelled on `ℂ`: `isPreconnected_compl_E`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `isPreconnected_compl_E`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

/-- **The complement of a closed chart disc is connected**, when the surface is. A clopen piece
of the complement that misses the surrounding annulus is clopen in the whole surface. -/
theorem isPreconnected_compl_E [T2Space X] [PreconnectedSpace X] : IsPreconnected d.Eᶜ := by
  set A : Set X := d.φ.symm '' (ball d.c d.b \ closedBall d.c d.ρ)
  have hAsub : A ⊆ d.Eᶜ := by
    rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, hwz⟩
    have := d.φ.symm.injOn (d.closedBall_subset_target hw) (d.ball_b_subset hz.1) hwz
    subst this; exact hz.2 hw
  have hA : IsPreconnected A :=
    (isPreconnected_annulus d.c d.ρ_pos.le).image _
      (d.φ.continuousOn_symm.mono (diff_subset.trans d.ball_b_subset))
  -- the neighbourhood of `E` made of `E` and the annulus
  set N : Set X := d.φ.symm '' ball d.c d.b
  have hNopen : IsOpen N := by
    rw [show N = d.φ.source ∩ d.φ ⁻¹' ball d.c d.b from
      d.φ.symm_image_eq_source_inter_preimage d.ball_b_subset]
    exact d.φ.isOpen_inter_preimage isOpen_ball
  have hEN : d.E ⊆ N := image_mono (closedBall_subset_ball d.ρ_lt_b)
  have hN : N ⊆ d.E ∪ A := by
    rintro _ ⟨z, hz, rfl⟩
    by_cases hzr : z ∈ closedBall d.c d.ρ
    · exact Or.inl ⟨z, hzr, rfl⟩
    · exact Or.inr ⟨z, ⟨hz, hzr⟩, rfl⟩
  rw [isPreconnected_iff_subset_of_disjoint]
  intro u v hu hv hcov hdisj
  -- the annulus lies on one side
  have key : ∀ u v : Set X, IsOpen u → IsOpen v → d.Eᶜ ⊆ u ∪ v → d.Eᶜ ∩ (u ∩ v) = ∅ →
      A ⊆ u → d.Eᶜ ⊆ u := by
    intro u v hu hv hcov hdisj hAu
    set W := d.Eᶜ ∩ v
    have hWopen : IsOpen W := d.isClosed_E.isOpen_compl.inter hv
    have hWclosed : IsClosed W := by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      by_cases hyE : y ∈ d.E
      · refine Filter.mem_of_superset (hNopen.mem_nhds (hEN hyE)) ?_
        intro z hzN hzW
        rcases hN hzN with hzE | hzA
        · exact hzW.1 hzE
        · exact (hdisj.subset ⟨hzW.1, hAu hzA, hzW.2⟩ : z ∈ (∅ : Set X))
      · have hyu : y ∈ u := by
          rcases hcov hyE with h | h
          · exact h
          · exact absurd ⟨hyE, h⟩ hy
        refine Filter.mem_of_superset ((d.isClosed_E.isOpen_compl.inter hu).mem_nhds ⟨hyE, hyu⟩) ?_
        rintro z ⟨hzE, hzu⟩ hzW
        exact (hdisj.subset ⟨hzE, hzu, hzW.2⟩ : z ∈ (∅ : Set X))
    rcases isClopen_iff.1 ⟨hWclosed, hWopen⟩ with h | h
    · intro y hy
      rcases hcov hy with h' | h'
      · exact h'
      · exact absurd (show y ∈ W from ⟨hy, h'⟩) (h ▸ notMem_empty y)
    · obtain ⟨e, he⟩ := d.E_nonempty
      exact absurd (show e ∈ W from h ▸ mem_univ e).1 (not_not.2 he)
  have hAdisj : A ∩ (u ∩ v) = ∅ :=
    subset_empty_iff.1 (hdisj ▸ inter_subset_inter_left _ hAsub)
  rcases (isPreconnected_iff_subset_of_disjoint.1 hA) u v hu hv (hAsub.trans hcov) hAdisj
    with hAu | hAv
  · exact Or.inl (key u v hu hv hcov hdisj hAu)
  · exact Or.inr (key v u hv hu (by rw [union_comm]; exact hcov)
      (by rw [inter_comm v]; exact hdisj) hAv)

end ChartDisc

end MathlibExt.Rado
