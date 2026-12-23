import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric

/-!
# A compact box of the upper half space

Archimedean step: T3 `isCompact_box`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics

/-- The box `|z|² ≤ 1/2`, `t² ≥ 1/2`, `t ≤ 2` is compact. -/
theorem isCompact_box :
    IsCompact {y : H3 | Complex.normSq y.z ≤ 1 / 2 ∧ 1 / 2 ≤ y.t ^ 2 ∧ y.t ≤ 2} := by
  let K : Set (ℂ × ℝ) := Metric.closedBall 0 1 ×ˢ Icc (1 / 2) 2
  have hr : K ⊆ range H3.coords := by
    rw [H3.range_coords]
    exact fun x hx => (by norm_num : (0 : ℝ) < 1 / 2).trans_le hx.2.1
  have hK : IsCompact (H3.coords ⁻¹' K) :=
    (H3.isOpenEmbedding_coords.isInducing.isCompact_preimage_iff hr).2
      ((isCompact_closedBall _ _).prod isCompact_Icc)
  have hc : Continuous H3.coords := H3.isOpenEmbedding_coords.continuous
  refine hK.of_isClosed_subset ?_ ?_
  · refine IsClosed.inter (isClosed_le (Complex.continuous_normSq.comp (continuous_fst.comp hc))
      continuous_const) (IsClosed.inter (isClosed_le continuous_const
        ((continuous_snd.comp hc).pow 2)) (isClosed_le (continuous_snd.comp hc) continuous_const))
  · rintro y ⟨h1, h2, h3⟩
    have := y.pos
    refine ⟨?_, ?_, h3⟩
    · rw [mem_closedBall_zero_iff]
      rw [Complex.normSq_eq_norm_sq] at h1
      exact (sq_le_one_iff₀ (norm_nonneg _)).1 (h1.trans (by norm_num))
    · show 1 / 2 ≤ y.t
      nlinarith

end QOU.HyperbolicVolume
