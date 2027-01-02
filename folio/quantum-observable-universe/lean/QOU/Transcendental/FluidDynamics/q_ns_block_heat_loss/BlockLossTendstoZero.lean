import QOU.Transcendental.FluidDynamics.q_ns_block_heat_loss.ModeTendsto

/-!
# `q_ns_block_heat_loss`, step 3 of 4: `blockLoss_tendsto_zero`

Split from `QOU.Transcendental.FluidDynamics.q_ns_block_heat_loss` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 blockLoss_tendsto_zero
-/

namespace QOU.FluidDynamics.QNsBlockHeatLoss

open Filter Topology QOU.AlgebraicSubstrate.OqSU2

/-- **No energy loss in the limit.** -/
theorem blockLoss_tendsto_zero {e : ℕ → ℝ} (he : ∀ n, 0 ≤ e n) (hs : Summable e) {T : ℝ}
    (hT : 0 ≤ T) : Tendsto (blockLoss e T) (𝓝[>] 1) (𝓝 0) := by
  have key := tendsto_tsum_of_dominated_convergence (𝓕 := 𝓝[>] (1 : ℝ))
    (f := fun q n => e n * (1 - Real.exp (-(2 * nuQ q * blockEig q n * T))))
    (g := fun _ => (0 : ℝ)) (bound := e) hs
    (fun n => (mode_tendsto e T n).mono_left nhdsWithin_le_nhds) ?_
  · have h := key; simp only [tsum_zero] at h; exact h
  · filter_upwards [self_mem_nhdsWithin] with q hq n
    have hq1 : (1 : ℝ) < q := hq
    have hx : 0 ≤ 2 * nuQ q * blockEig q n * T :=
      mul_nonneg (mul_nonneg (by linarith [nuQ_nonneg hq1.le]) (blockEig_nonneg (by linarith) n)) hT
    have hexp_le : Real.exp (-(2 * nuQ q * blockEig q n * T)) ≤ 1 :=
      Real.exp_le_one_iff.mpr (by linarith)
    have hexp_pos := Real.exp_pos (-(2 * nuQ q * blockEig q n * T))
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (he n) (by linarith))]
    nlinarith [he n]

end QOU.FluidDynamics.QNsBlockHeatLoss
