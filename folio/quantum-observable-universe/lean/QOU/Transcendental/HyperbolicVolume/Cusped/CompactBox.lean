import QOU.Transcendental.HyperbolicVolume.Smearing.Connected
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace

/-!
# Compact sets of `H³` lie in compact connected sets

Archimedean step: T3 exists_isPreconnected_superset
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics

/-- **Compact sets lie in compact connected sets**, namely in boxes `{‖z - z₀‖ ≤ R, a ≤ t ≤ R}`. -/
theorem exists_isPreconnected_superset {A : Set H3} (hA : IsCompact A) :
    ∃ A', A ⊆ A' ∧ IsCompact A' ∧ IsPreconnected A' := by
  let q : H3 := ⟨0, 1, one_pos⟩
  obtain ⟨C, hC⟩ := hA.isBounded.subset_closedBall q
  set R := 2 * Real.cosh C * q.t
  let K : Set (ℂ × ℝ) := Metric.closedBall q.z R ×ˢ Icc (q.t / (2 * Real.cosh C)) R
  have hc : 0 < 2 * Real.cosh C := by have := Real.cosh_pos C; positivity
  have hr : K ⊆ range H3.coords := by
    rw [show range H3.coords = {x : ℂ × ℝ | 0 < x.2} from
      Subset.antisymm (range_subset_iff.2 H3.pos) fun x h => ⟨⟨x.1, x.2, h⟩, rfl⟩]
    exact fun x hx => (div_pos q.pos hc).trans_le hx.2.1
  refine ⟨H3.coords ⁻¹' K, fun p hp => ?_, ?_, ?_⟩
  · have hp := Metric.mem_closedBall.1 (hC hp)
    have h1 := near hp
    have h2 := near (p := q) (q := p) (C := C) (by rw [dist_comm]; exact hp)
    exact ⟨by rw [Metric.mem_closedBall, dist_eq_norm]; exact h1.2,
      (div_le_iff₀' hc).2 h2.1, h1.1⟩
  · exact (H3.isOpenEmbedding_coords.isInducing.isCompact_preimage_iff hr).2
      ((isCompact_closedBall _ _).prod isCompact_Icc)
  · refine (H3.isOpenEmbedding_coords.isInducing.isPreconnected_image).1 ?_
    rw [image_preimage_eq_of_subset hr]
    exact ((convex_closedBall _ _).prod (convex_Icc _ _)).isPreconnected

end QOU.HyperbolicVolume
