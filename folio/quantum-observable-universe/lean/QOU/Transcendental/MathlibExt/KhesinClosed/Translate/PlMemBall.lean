import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.PlRing

/-!
# The two ways to write the linking number: `pl_mem_ball`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 pl_mem_ball
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma pl_mem_ball {w : ℂ} : pl w ∈ Metric.ball (0 : KhesinCorrected.E2) 1 ↔
    w ∈ Metric.ball (0 : ℂ) 1 := by
  rw [mem_ball_zero_iff, mem_ball_zero_iff, pl.norm_map]

end

end MathlibExt.KhesinClosed
