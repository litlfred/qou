import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture.WhiteheadInnerSumSaddle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `WhiteheadVolumeConjecture`, step 8 of 11: `tendsto_slack_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_slack_zero
-/


namespace QOU.Knot.WhiteheadVC

open Real Finset


/-- **Slack-vanishing brick.**  `(2π/N)·log N → 0` — the term-count slack in the
    saddle bound `whiteheadInnerSum_saddle` vanishes under the `(2π/N)` scaling,
    so both envelopes converge to the same saddle value.  (Mathlib
    `Real.tendsto_log_div_atTop`.) -/
theorem tendsto_slack_zero :
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N)
      Filter.atTop (nhds 0) := by
  have h0 : Filter.Tendsto (fun x : ℝ => Real.log x ^ 1 / (1 * x + 0))
      Filter.atTop (nhds 0) := tendsto_pow_log_div_mul_add_atTop 1 0 1 one_ne_zero
  have h : Filter.Tendsto (fun N : ℕ => Real.log (N : ℝ) / (N : ℝ))
      Filter.atTop (nhds 0) := by
    refine (h0.comp tendsto_natCast_atTop_atTop).congr (fun N => ?_)
    simp
  have h2 := h.const_mul (2 * π)
  rw [mul_zero] at h2
  refine h2.congr (fun N => ?_)
  ring


end QOU.Knot.WhiteheadVC
