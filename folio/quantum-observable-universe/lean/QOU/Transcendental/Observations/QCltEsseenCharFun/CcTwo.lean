import QOU.Transcendental.Observations.QCltEsseenCharFun.CcOne
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 4 of 14: `cc_two`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cc_two
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}

section Analytic

variable (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
include hexp


theorem cc_two [IsProbabilityMeasure μ] (hcent : ∫ x, x ∂μ = 0) :
    cc μ 2 = variance id μ / 2 := by
  have h2 := iteratedDeriv_two_cgf (mem_interior hexp 0)
  have h1 := deriv_cgf_zero (mem_interior hexp 0)
  simp only [id, zero_mul, Real.exp_zero, mul_one, mgf_zero, div_one] at h2 h1
  rw [variance_of_integral_eq_zero measurable_id.aemeasurable (by simpa using hcent)]
  simp [cc, cumulant, h2, h1, hcent]

end Analytic


end QOU.Observations.QCltEsseenCharFun
