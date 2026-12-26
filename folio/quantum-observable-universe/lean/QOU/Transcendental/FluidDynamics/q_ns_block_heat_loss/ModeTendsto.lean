import QOU.Transcendental.FluidDynamics.q_ns_block_heat_loss

/-!
# `q_ns_block_heat_loss`, step 2 of 4: `mode_tendsto`

Split from `QOU.Transcendental.FluidDynamics.q_ns_block_heat_loss` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mode_tendsto
-/

namespace QOU.FluidDynamics.QNsBlockHeatLoss

open Filter Topology QOU.AlgebraicSubstrate.OqSU2

/-- Each mode's lost fraction tends to 0 as `q → 1`. -/
theorem mode_tendsto (e : ℕ → ℝ) (T : ℝ) (n : ℕ) :
    Tendsto (fun q => e n * (1 - Real.exp (-(2 * nuQ q * blockEig q n * T)))) (𝓝 1)
      (𝓝 0) := by
  have hν : ContinuousAt nuQ 1 := by unfold nuQ; fun_prop (disch := norm_num)
  have h : ContinuousAt (fun q => e n * (1 - Real.exp (-(2 * nuQ q * blockEig q n * T)))) 1 := by
    have := continuousAt_blockEig n
    fun_prop
  have h1 : e n * (1 - Real.exp (-(2 * nuQ 1 * blockEig 1 n * T))) = 0 := by simp [nuQ_one]
  simpa [h1] using h.tendsto

end QOU.FluidDynamics.QNsBlockHeatLoss
