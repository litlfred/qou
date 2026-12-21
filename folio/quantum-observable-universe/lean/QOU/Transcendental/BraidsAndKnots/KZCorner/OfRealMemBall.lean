import QOU.Transcendental.BraidsAndKnots.KZCorner.HasDerivAtCompOfReal
import QOU.Transcendental.BraidsAndKnots.KZCorner

/-!
# `KZCorner`, step 6 of 9: `ofReal_mem_ball`

Split from `QOU.Transcendental.BraidsAndKnots.KZCorner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ofReal_mem_ball
-/

namespace QOU.KZ.KZCorner

open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem ofReal_mem_ball {t ε : ℝ} (ht : 0 < t) (htε : t < ε) :
    (t : ℂ) ∈ Metric.ball (0 : ℂ) ε := by
  simp [abs_of_pos ht, htε]

end QOU.KZ.KZCorner
