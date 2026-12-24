import QOU.Transcendental.Observations.QCltEsseenCharFun.CcZero
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 3 of 14: `cc_one`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cc_one
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Analytic

variable (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
include hexp


theorem cc_one [IsProbabilityMeasure μ] (hcent : ∫ x, x ∂μ = 0) : cc μ 1 = 0 := by
  have := deriv_cgf_zero (mem_interior hexp 0)
  simp only [id] at this
  simp [cc, cumulant, iteratedDeriv_one, this, hcent]


end Analytic
end QOU.Observations.QCltEsseenCharFun
