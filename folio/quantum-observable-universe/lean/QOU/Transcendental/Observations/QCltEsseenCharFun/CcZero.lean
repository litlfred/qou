import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 2 of 14: `cc_zero`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cc_zero
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Analytic

variable (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
include hexp


omit hexp in
theorem cc_zero [IsProbabilityMeasure μ] : cc μ 0 = 0 := by
  simp [cc, cumulant, cgf_zero]


end Analytic
end QOU.Observations.QCltEsseenCharFun
