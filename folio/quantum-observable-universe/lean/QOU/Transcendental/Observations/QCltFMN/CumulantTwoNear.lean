import QOU.Transcendental.Observations.QCltFMN.ZeroMemInterior

/-!
# `QCltFMN`, step 3 of 12: `cumulant_two_near`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `cumulant_two_near`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory Filter Topology Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun

variable {μ : Measure ℝ} {N D A : ℝ}

/-- The second cumulant of a centred law is its variance. -/
theorem cumulant_two_near (h : HasMGFNearZero μ) (hcent : ∫ x, x ∂μ = 0)
    [IsProbabilityMeasure μ] : cumulant μ 2 = variance id μ := by
  have h2 := iteratedDeriv_two_cgf (zero_mem_interior h)
  have h1 := deriv_cgf_zero (zero_mem_interior h)
  simp only [id, zero_mul, Real.exp_zero, mul_one, mgf_zero, div_one] at h2 h1
  rw [variance_of_integral_eq_zero measurable_id.aemeasurable (by simpa using hcent)]
  simp [cumulant, h2, h1, hcent]

end QOU.Observations.QCltFMN
