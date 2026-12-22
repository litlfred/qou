import QOU.Transcendental.Observations.QCltFMN.ZeroMemInterior

/-!
# `QCltFMN`, step 4 of 12: `eventually_hasSum_cgf_near`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `eventually_hasSum_cgf_near`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory Filter Topology Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun

variable {μ : Measure ℝ} {N D A : ℝ}

/-- Near `0` the cumulant generating function is the sum of its Taylor series. -/
theorem eventually_hasSum_cgf_near (h : HasMGFNearZero μ) :
    ∀ᶠ t in 𝓝 (0 : ℝ), HasSum (fun n => cc μ n * t ^ n) (cgf id μ t) := by
  have h := (analyticAt_cgf (zero_mem_interior h)).hasFPowerSeriesAt
  filter_upwards [h.eventually_hasSum] with t ht
  simpa [FormalMultilinearSeries.ofScalars_apply_eq, cc, cumulant, mul_comm] using ht

end QOU.Observations.QCltFMN
