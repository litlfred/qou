import QOU.Transcendental.FluidDynamics.q_ns_block_heat_loss.BlockLossTendstoZero

/-!
# `q_ns_block_heat_loss`, step 4 of 4: `no_uniform_loss`

Split from `QOU.Transcendental.FluidDynamics.q_ns_block_heat_loss` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_uniform_loss
-/

namespace QOU.FluidDynamics.QNsBlockHeatLoss

open Filter Topology QOU.AlgebraicSubstrate.OqSU2

/-- **No uniform energy loss.** On no window `(1, q₀]` is the loss bounded below by a
`δ > 0`. So the hypothesis of `alpha_ge_one_of_anomaly` fails for the linear block flow. -/
theorem no_uniform_loss {e : ℕ → ℝ} (he : ∀ n, 0 ≤ e n) (hs : Summable e) {T : ℝ}
    (hT : 0 ≤ T) {q₀ δ : ℝ} (hq₀ : 1 < q₀) (hδ : 0 < δ) :
    ¬ ∀ q ∈ Set.Ioc 1 q₀, δ ≤ blockLoss e T q := by
  intro h
  have hev : ∀ᶠ q in 𝓝[>] (1 : ℝ), blockLoss e T q < δ :=
    (blockLoss_tendsto_zero he hs hT).eventually (gt_mem_nhds hδ)
  have hwin : ∀ᶠ q in 𝓝[>] (1 : ℝ), q ∈ Set.Ioc 1 q₀ := Ioc_mem_nhdsGT hq₀
  obtain ⟨q, hlt, hmem⟩ := (hev.and hwin).exists
  exact absurd (h q hmem) (not_le.mpr hlt)

end QOU.FluidDynamics.QNsBlockHeatLoss
