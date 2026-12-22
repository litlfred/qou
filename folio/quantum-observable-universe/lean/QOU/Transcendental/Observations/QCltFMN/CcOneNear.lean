import QOU.Transcendental.Observations.QCltFMN.ZeroMemInterior

/-!
# `QCltFMN`, step 2 of 12: `cc_one_near`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `cc_one_near`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory Filter Topology Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun

variable {μ : Measure ℝ} {N D A : ℝ}

/-- The first Taylor coefficient of the cumulant generating function of a centred law is `0`. -/
theorem cc_one_near (h : HasMGFNearZero μ) (hcent : ∫ x, x ∂μ = 0) [IsProbabilityMeasure μ] :
    cc μ 1 = 0 := by
  have := deriv_cgf_zero (zero_mem_interior h)
  simp only [id] at this
  simp [cc, cumulant, iteratedDeriv_one, this, hcent]

end QOU.Observations.QCltFMN
