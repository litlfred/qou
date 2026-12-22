import QOU.Transcendental.Observations.QCltEsseenCharFun.LeRadiusSer
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 9 of 14: `ser_sum_eq`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ser_sum_eq
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}


section Identity

open Complex

variable {N D A : ℝ}

theorem ser_sum_eq (z : ℂ) : (ser μ).sum z = ∑' n, (cc μ n : ℂ) * z ^ n := by
  simp [FormalMultilinearSeries.sum, ser, mul_comm]


end Identity
end QOU.Observations.QCltEsseenCharFun
