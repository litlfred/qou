import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Topology.MetricSpace.Basic
import QOU.BraidsAndKnots.mobius_frobenius_kernel

/-!
# Transcendental / Filter Companion for `QOU.BraidsAndKnots.mobius_frobenius_kernel`

Bridges the algebraic ε–δ `MobiusFrobeniusKernelContext ℝ E` to Mathlib's
`Filter.Tendsto` on punctured neighbourhoods over `[NormedAddCommGroup E]`
behind `QOU/Transcendental/` (bean `qou-dk7p`).
-/

namespace QOU.BraidsAndKnots

open Filter Topology

/-- From an ordered-ring `MobiusFrobeniusKernelContext ℝ E` with
`distSq v = ‖v‖ ^ 2`, the `q → 1` (`q ≠ 1`) filter limit holds. -/
theorem mobius_frobenius_kernel_tendsto {E : Type*} [NormedAddCommGroup E]
    [ctx : MobiusFrobeniusKernelContext ℝ E]
    (hdist : ∀ v : E, ctx.distSq v = ‖v‖ ^ 2)
    (s t : ℝ) (hst : ctx.γ s ≠ ctx.γ t) :
    Filter.Tendsto (fun q => ctx.K_FH q s t)
      (nhdsWithin 1 {q : ℝ | q ≠ 1})
      (nhds (1 / ‖ctx.γ s - ctx.γ t‖ ^ 2)) := by
  rw [Metric.tendsto_nhdsWithin_nhds]
  intro ε hε
  obtain ⟨δ, hδ, hbound⟩ := mobius_frobenius_kernel s t hst ε hε
  refine ⟨δ, hδ, fun {q} hqne hqdist => ?_⟩
  rw [Real.dist_eq] at hqdist ⊢
  rw [← hdist, one_div, ← Ring.inverse_eq_inv']
  exact hbound q hqne hqdist

end QOU.BraidsAndKnots
