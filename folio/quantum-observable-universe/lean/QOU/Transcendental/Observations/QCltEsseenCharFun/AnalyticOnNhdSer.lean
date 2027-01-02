import QOU.Transcendental.Observations.QCltEsseenCharFun.SerSumEq
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 10 of 14: `analyticOnNhd_ser`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 analyticOnNhd_ser
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Identity

open Complex
variable {N D A : ℝ}


theorem analyticOnNhd_ser (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) :
    AnalyticOnNhd ℂ (ser μ).sum (Metric.ball 0 (rad D A)) := by
  have hpos : 0 < (ser μ).radius :=
    lt_of_lt_of_le (ENNReal.ofReal_pos.2 (rad_pos hD hA)) (le_radius_ser hD hA hcum)
  refine ((ser μ).hasFPowerSeriesOnBall hpos).analyticOnNhd.mono ?_
  rw [← Metric.eball_ofReal]
  exact Metric.eball_subset_eball (le_radius_ser hD hA hcum)


end Identity
end QOU.Observations.QCltEsseenCharFun
