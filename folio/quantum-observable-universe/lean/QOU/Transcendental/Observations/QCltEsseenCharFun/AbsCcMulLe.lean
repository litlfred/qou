import QOU.Transcendental.Observations.QCltEsseenCharFun.RadPos
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 7 of 14: `abs_cc_mul_le`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_cc_mul_le
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Bound

variable {N D A : ℝ}


theorem abs_cc_mul_le (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {n : ℕ}
    (hn : 2 ≤ n) (r : ℝ) (hr : 0 ≤ r) :
    |cc μ n| * r ^ n ≤ N / (2 * D) * (2 * Real.exp 1 * D * A * r) ^ n := by
  rw [mul_pow, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right (abs_cc_le hD hA hcum hn) (by positivity)


end Bound
end QOU.Observations.QCltEsseenCharFun
