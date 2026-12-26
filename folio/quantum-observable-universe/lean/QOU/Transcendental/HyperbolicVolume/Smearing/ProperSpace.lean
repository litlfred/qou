import QOU.Transcendental.HyperbolicVolume.Smearing.Near

/-!
# `H³` is a proper metric space

Its closed balls are compact.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex Set QOU.FluidDynamics

/-- Closed balls of `H³` are compact. -/
instance instProperSpaceH3 : ProperSpace H3 := ⟨fun q C => by
  set R := 2 * Real.cosh C * q.t
  let K : Set (ℂ × ℝ) := Metric.closedBall q.z R ×ˢ Icc (q.t / (2 * Real.cosh C)) R
  have hc : 0 < 2 * Real.cosh C := by have := Real.cosh_pos C; positivity
  have hK : IsCompact (H3.coords ⁻¹' K) := by
    refine (H3.isOpenEmbedding_coords.isInducing.isCompact_preimage_iff ?_).2
      ((isCompact_closedBall _ _).prod isCompact_Icc)
    rw [show range H3.coords = {x : ℂ × ℝ | 0 < x.2} from
      Subset.antisymm (range_subset_iff.2 H3.pos) fun x h => ⟨⟨x.1, x.2, h⟩, rfl⟩]
    exact fun x hx => (div_pos q.pos hc).trans_le hx.2.1
  refine hK.of_isClosed_subset Metric.isClosed_closedBall fun p hp => ?_
  have h1 := near (Metric.mem_closedBall.1 hp)
  have h2 := near (p := q) (q := p) (C := C) (by rw [dist_comm]; exact hp)
  exact ⟨by rw [Metric.mem_closedBall, dist_eq_norm]; exact h1.2,
    (div_le_iff₀' hc).2 h2.1, h1.1⟩⟩

end QOU.HyperbolicVolume
